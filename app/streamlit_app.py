import streamlit as st
import pandas as pd
import plotly.express as px
import plotly.graph_objects as go
from pathlib import Path

st.set_page_config(page_title="Healthcare Operations Command Center", page_icon="🏥", layout="wide")

st.markdown("""
<style>
    .main {background-color: #0E1117;}
    [data-testid="stMetricValue"] {font-size: 30px;}
    .block-container {padding-top: 1.5rem;}
    div[data-testid="stMetric"] {background: linear-gradient(135deg, #151922 0%, #1d2430 100%); border: 1px solid #2A3342; padding: 18px; border-radius: 16px;}
    h1, h2, h3 {letter-spacing: -0.02em;}
</style>
""", unsafe_allow_html=True)

@st.cache_data
def load_data(uploaded_file=None):
    if uploaded_file is not None:
        data = pd.read_csv(uploaded_file)
    else:
        default_path = Path(__file__).resolve().parents[1] / "data" / "sample" / "demo_hospital_admissions_2025.csv"
        data = pd.read_csv(default_path)
    data["admission_date"] = pd.to_datetime(data["admission_date"], errors="coerce")
    data["discharge_date"] = pd.to_datetime(data["discharge_date"], errors="coerce")
    data["length_of_stay"] = (data["discharge_date"] - data["admission_date"]).dt.days.clip(lower=0)
    data["month"] = data["admission_date"].dt.to_period("M").astype(str)
    data["discharge_day"] = data["discharge_date"].dt.day_name()
    data["age_group"] = pd.cut(data["patient_age"], bins=[0,17,64,120], labels=["Paediatric","Adult","Senior"])
    return data

st.title("🏥 Healthcare Operations Command Center")
st.caption("SQL portfolio project demo: admissions, mortality, length-of-stay and discharge intelligence")

with st.sidebar:
    st.header("Controls")
    uploaded = st.file_uploader("Upload Kaggle HDHI CSV or use demo sample", type=["csv"])
    df = load_data(uploaded)
    region = st.multiselect("Region", sorted(df["region"].dropna().unique()), default=sorted(df["region"].dropna().unique()))
    admission_type = st.multiselect("Admission Type", sorted(df["admission_type"].dropna().unique()), default=sorted(df["admission_type"].dropna().unique()))
    df = df[df["region"].isin(region) & df["admission_type"].isin(admission_type)]

admissions = len(df)
mortality = (df["outcome"].eq("Deceased").mean() * 100) if admissions else 0
alos = df["length_of_stay"].mean() if admissions else 0
duplicates = df.duplicated(subset=["patient_id","hospital_name","admission_date","discharge_date"], keep=False).sum()
emergency_share = (df["admission_type"].eq("Emergency").mean() * 100) if admissions else 0

k1,k2,k3,k4,k5 = st.columns(5)
k1.metric("Admissions", f"{admissions:,}")
k2.metric("Mortality Rate", f"{mortality:.1f}%")
k3.metric("Avg Length of Stay", f"{alos:.1f} days")
k4.metric("Duplicate Flags", f"{duplicates:,}")
k5.metric("Emergency Share", f"{emergency_share:.1f}%")

st.divider()

left, right = st.columns([1.25, 1])
with left:
    monthly = df.groupby("month", as_index=False).agg(admissions=("admission_id","count"), deaths=("outcome", lambda s: (s=="Deceased").sum()))
    monthly["mortality_rate"] = monthly["deaths"] / monthly["admissions"] * 100
    fig = go.Figure()
    fig.add_trace(go.Scatter(x=monthly["month"], y=monthly["admissions"], mode="lines+markers", name="Admissions"))
    fig.add_trace(go.Bar(x=monthly["month"], y=monthly["mortality_rate"], name="Mortality %", yaxis="y2", opacity=.45))
    fig.update_layout(title="Admissions Trend with Mortality Overlay", template="plotly_dark", height=420, yaxis_title="Admissions", yaxis2=dict(title="Mortality %", overlaying="y", side="right"), legend=dict(orientation="h"))
    st.plotly_chart(fig, use_container_width=True)
with right:
    risk = df.groupby(["region","age_group"], observed=False).agg(admissions=("admission_id","count"), mortality=("outcome", lambda s: (s=="Deceased").mean()*100), alos=("length_of_stay","mean")).reset_index()
    fig = px.scatter(risk, x="alos", y="mortality", size="admissions", color="region", hover_name="age_group", template="plotly_dark", title="Operational Risk Matrix: ALOS vs Mortality", labels={"alos":"Avg Length of Stay", "mortality":"Mortality %"})
    fig.update_layout(height=420)
    st.plotly_chart(fig, use_container_width=True)

c1, c2 = st.columns(2)
with c1:
    hosp = df.groupby("hospital_name", as_index=False).agg(admissions=("admission_id","count"), avg_los=("length_of_stay","mean"), mortality=("outcome", lambda s: (s=="Deceased").mean()*100)).sort_values("admissions", ascending=False)
    fig = px.treemap(hosp, path=["hospital_name"], values="admissions", color="mortality", template="plotly_dark", title="Hospital Admission Concentration")
    fig.update_layout(height=390)
    st.plotly_chart(fig, use_container_width=True)
with c2:
    heat = df.pivot_table(index="age_group", columns="discharge_day", values="admission_id", aggfunc="count", fill_value=0, observed=False)
    ordered=["Monday","Tuesday","Wednesday","Thursday","Friday","Saturday","Sunday"]
    heat=heat[[c for c in ordered if c in heat.columns]]
    fig = px.imshow(heat, text_auto=True, aspect="auto", template="plotly_dark", title="Discharge Pattern Heatmap by Age Group")
    fig.update_layout(height=390)
    st.plotly_chart(fig, use_container_width=True)

st.subheader("Clean Admissions Preview")
st.dataframe(df.sort_values("admission_date", ascending=False).head(50), use_container_width=True)
