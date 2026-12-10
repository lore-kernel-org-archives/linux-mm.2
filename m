Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2269606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GLc3OoAc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iFWgj6w5
Received: by kanga.kvack.org (Postfix)
	id 12D1F6B0800; Thu, 10 Dec 2026 07:37:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 103DE6B0808; Thu, 10 Dec 2026 07:37:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F34DE6B080F; Thu, 10 Dec 2026 07:37:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id BC36C6B0800
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:37:16 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 4DE95A0721
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:37:16 +0000 (UTC)
X-FDA: 85528023672.27.6094C18
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	by imf22.hostedemail.com (Postfix) with ESMTP id A42A7C0004
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:37:13 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=qualcomm.com header.s=qcppdkim1 header.b=GLc3OoAc;
	dkim=pass header.d=oss.qualcomm.com header.s=google header.b=iFWgj6w5;
	spf=pass (imf22.hostedemail.com: domain of karim.manaouil@oss.qualcomm.com designates 205.220.168.131 as permitted sender) smtp.mailfrom=karim.manaouil@oss.qualcomm.com;
	dmarc=pass (policy=none) header.from=oss.qualcomm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796906234;
	b=7x+ONHbFMoxIgTVV/lZK8lXWsV5ZNueh1JTttsXyp+pcoSfEmA3WX0sHQ58qOZriNR1FZV
	m3xeNGS+wce4N97l0xRnTfgUlkrOw/oiJAnLB+gCDvpanZs46y56UFS/FNo2VBW9U2tFWj
	Tux/AZf8yyna9GRlg26Fs9F44zxIDGI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796906234;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=b/eCGruRH5suPZS2b1kpCMOFbwvorP6v9VbvnD1ZHEI=;
	b=hEKGoCXnzkuh8sthay4wJtM1usO3wTNII5XuVBBQp6yVYFpMhrtA9GY0tdqNmlSxw4FTqj
	0dL54aDLqLaOYIRbUbHLacANXwZyOgsjfctBW8SW0/sqgP+6uxfIWpWSbTGJRiOIpoDB+r
	XMKAcEAm3xM+vtWmy4Y9BlfMQLn3SNc=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=qualcomm.com header.s=qcppdkim1 header.b=GLc3OoAc;
	dkim=pass header.d=oss.qualcomm.com header.s=google header.b=iFWgj6w5;
	spf=pass (imf22.hostedemail.com: domain of karim.manaouil@oss.qualcomm.com designates 205.220.168.131 as permitted sender) smtp.mailfrom=karim.manaouil@oss.qualcomm.com;
	dmarc=pass (policy=none) header.from=oss.qualcomm.com
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAdQB52397141
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:37:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=b/eCGruRH5suPZS2b1kpCMOF
	bwvorP6v9VbvnD1ZHEI=; b=GLc3OoAcJ5V3p0cOXiuvjQ6VW7z3G3tNXfukaXc0
	y83Z5HmFfxPC3CJ6ZbJGwmRyiJP+RlvlmHGn+FLm58W1GDWw7pdEaOlURu01dEGu
	A+8/NYf/LJhs+VjJMTxXOdfbU5fA0M6nZ3yZIsknGheQ/Wr4BXCdt49GMqlC/04r
	qzlW/qNRqS2Ckc8rO+n3/Q1s5Hy6bNre7uPkgltekQCS/YG6PRW1jGTpnVlrJkqi
	wlBcKi8d/3aKUlJBVYARN3h0/q3ilwUrazXLko6pmD4qy4EGN1J+oHWuUKKq/PTR
	TJq4AEGHbem2+XWAOZJcYncW/UnGWyFfLIq+mv/I4hYWzA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2n9pb3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:37:12 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc48fbca26so288521137.3
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:37:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796906231; x=1797511031; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b/eCGruRH5suPZS2b1kpCMOFbwvorP6v9VbvnD1ZHEI=;
        b=iFWgj6w5NgQqLAb0IIB7vZkF/CQD+9RHHwUr//JEU8MNZlBIZCEGQNP1PqD84t5KLt
         D+tYa1neA1au/j3eE4WJ9v4eF6S6E5EUhU5nqtFK2+y2i03scbFJjChhyb8RnJtwIABP
         9V+0c25D10nXC9CWqK9/Qp4E5LUQwePGaeRWZYxHL/2hC/u0n6I8D+C4aYo4Erh+2jiv
         8RXubLP8gKZUQ6KA3v3H4atNfUTLCVVqh0Xctr4R2V+tbBSLXFAlkoMVg5dM5ufzgkhJ
         4Ui54n1ozy9WR5A5gcTC/X1L8JgKCFz2wNdtBRcuXAku1YBTH27WpCnr9hGE8x2H4CY3
         Od3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906231; x=1797511031;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b/eCGruRH5suPZS2b1kpCMOFbwvorP6v9VbvnD1ZHEI=;
        b=xY+xyMDnDc4xS7bXk2apo9ztJRSSTxB3QKZwAR7W+Ng4JRkkVxT1ZK1LXH4vflQBl9
         xXyeXnxTYhj7j/A52gIMIDuWDe5HlaMZOlNRPLTpkeqwKDejYFkI46IGLfMmS1AkxE+6
         i+86C1+SorMy+6v85Q8mS8HRAnm2ggliRl3UT+g/PiKctwQknH5eb/HUMfdBjiRhTltE
         oD6h18aCa410FYCqUYf6gjP0PK9rovxDkcS6utv3UrYl4MCw0ADi+nVQQvxCu2krBrOa
         zs12A4XGglFb6VOLcryqPhyegcjoWRUDviz9lhyCNLsLVrJlJJZsLUx2sBtIQryFwMtP
         HQmQ==
X-Forwarded-Encrypted: i=1; AL+hErHhBTt7YA1oKGaYpu+XEHbe2lvf+G2QmUvQBgjQv8OcLi0MlsLF4aB8+7E6lQiYHTKcWc5Y4BEkUg==@kvack.org
X-Gm-Message-State: AB4q+uH/LZtWNgplIghyllqJExHYhNsuzyzCycy5JQgrUkSkl2og9iuT
	4Twy2DijF6CQLwXjwptU7ZikjSzI7I+QWnUKbxMowiYXyvKvmH92LRuJurP5jZgUjGTZXKPEi3F
	u44afJzP/75///zfJOB9+bT+6Q5Sws7ifqq4w+ZhT1svNAyuUca5hjA==
X-Gm-Gg: AZFdTZd9G5dM3FLmmT2g8OYwNh484yEa+2qtbNTp9gyVCRZLrikB8KC1/B+TiggzD2m
	GnheEoK75NLzcOHJFiXL+3Xaf/xszomP3xUFiYf+IjS9iKquoqci4Ar2dIi9oEPXmOIcIqFeXuq
	oyHKxpzsV+V0ieiWzk3IykByK853f0wc1aFJfevsnKM3j9EftxDAxMLezPBgNXRNKST2ib6x0IE
	lsUAbHzMEkb+ILvNE3usMmgleVH3KYvdOL/NkOOJU50ElfZi1yNTL/fLjtAjOOF8T6U6siU8pER
	UxqrwWBVEta3F1ibFJ3VfSJeHmlwjRBrMjfi3dTANk99d0rcNLVb2pJxhYZxeeFmtPv5UCR+LCR
	0RO7ZM/zN+z2PdjPskuXzbxuwKKahITGzW8ErdwYV9oQmuVyV2TUQkTIjQYE=
X-Received: by 2002:a05:6102:6f09:b0:7db:d7c:d5e2 with SMTP id ada2fe7eead31-7db48ae02c3mr2532391137.3.1796906231060;
        Thu, 10 Dec 2026 04:37:11 -0800 (PST)
X-Received: by 2002:a05:6102:6f09:b0:7db:d7c:d5e2 with SMTP id ada2fe7eead31-7db48ae02c3mr2532378137.3.1796906230483;
        Thu, 10 Dec 2026 04:37:10 -0800 (PST)
Received: from localhost ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a521b70sm13343174f8f.58.2026.12.10.04.37.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:37:09 -0800 (PST)
Date: Thu, 10 Dec 2026 12:37:08 +0000
From: Karim Manaouil <karim.manaouil@oss.qualcomm.com>
To: Ackerley Tng <ackerleytng@google.com>
Cc: linux-coco@lists.linux.dev, linux-mm@kvack.org, kvm@vger.kernel.org,
        pavan.kondeti@oss.qualcomm.com
Subject: Re: [Invitation] bi-weekly guest_memfd upstream call on 2026-12-10
 (2h earlier!)
Message-ID: <axqapSNoyubyvs9J@qcom.na.qualcomm.com>
References: <CAEvNRgHb0iGkL+AYEfmdSc6BmUND0M0DTwUjNPxQFnu07SWZEg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEvNRgHb0iGkL+AYEfmdSc6BmUND0M0DTwUjNPxQFnu07SWZEg@mail.gmail.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MCBTYWx0ZWRfX6cTeNNr/GN5Q
 gRpFoFMdSQuQAygOrwgh8U6t/G50vrbM8zRtNqa8zpxCvnGdLfvubBaSerugs4ubLUmcGweMTZA
 aYkS/ZW7CoYlfDOB/UNAI+1x89ngGS6JuNPu8UXf8+w4m2PgLpHtc2+ytx5wT6s8BHV3SJyad8U
 eKmlAazYFnwt1PEvo6utoNowX1FYsWEjASZ5J7ZjFlfWAqQYFZMniX6PS31ERRInQM7hQbYfJMR
 i87ARDXj9d2NQN+pmSpTVC8sh6S7XNvkVh/gvEoQo2sDIMj3JLw9YGLe2Wp3jwHPlP65TVsJeI9
 sWt9F92ZjZBfnSKV8fkd0G7hBKAXnHYsevHsvcbG7LO1rKfc9bMh1Sf+LryY8b6DgMzhPSuUJzE
 nXfafhBBhfhbjq+xC3qnlZtiGNoUHn0PYI/swjRE/XT/8DD1EEsZ6Z9JOmmmgFQxjLHfBlw+t8R
 xvMpGL54/AWztNAdmxw==
X-Proofpoint-ORIG-GUID: h8M8Ssjb9vjy9Mb1gT6gcAyNwEh_jLDB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MCBTYWx0ZWRfX00O/23ytSmBO
 H/V7KKEVhz7crId7wjXEmzPA1jPESyXLbNOyJ4y6OP55kutE6htHnzR5n/ucSDTj3evg6iEKrd7
 cjtjtMf6VCVQ3e6Bh9S2eH1dEj8WHEQ=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1a9cf8 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=1XWaLZrsAAAA:8 a=VwQbUJbxAAAA:8 a=COk6AnOGAAAA:8 a=KKAkSRfTAAAA:8
 a=VPRbO8Fi7tUjrvps1UwA:9 a=CjuIK1q_8ugA:10 a=-aSRE8QhW-JAV6biHavz:22
 a=TjNXssC_j7lpFel5tvFf:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: h8M8Ssjb9vjy9Mb1gT6gcAyNwEh_jLDB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1011 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100050
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: A42A7C0004
X-Rspam-User:
X-Stat-Signature: xkpbjii13m9tn51gwoboy7omimsp1tmm
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796906233-631963
X-HE-Meta: U2FsdGVkX19qLMxMKqSb1J5N4JeHg6827ox18uMKpu5OKWxUDVdevjvlLoOjWOY5M6AuD00c2YdkWM8XeiW8Eu6kmixR+y7NA3JItQbb7KpUloq1wZ3Rir5VaarAQQDYpKwbF7JSTKfcxJ3VqUWvRiRhr0orQy9Ei+V+b2uqKaJIL/fNMuhI/NbhKregkRWXyTPpEmbiQ6RaWfO5wXTvwCCZULeyIKzDf+S1vg2RwT8h63Da59Mbw7k7/mgxllXJAlEWS/PFXgct25vCQVTjTorbTUJj1puOUT7TdydR0yBHjau/t+M7u3kon3Dvvm98NufinK5hLsVr/xRAoMf384Gp/aeCwx09VRE1OiweZIQFeWGGoqdziQtT33qRAFeMDsO+NrtCxFTghWbDSWSDnP2Bv/JdGNaFeOdgAU89F2ga1P/mewlN3FcKW0yNpX2ny6yNxsXzMzFr1YftJGr1ByiyWhxWefIJhfDrJ0tv6w7Zw/ZUqWqD6czfAeoLRypGgP9Iwp+KL5C9MiNJLO8uvopI60xJK7A9Nr+zj8hv9uRlILvEs87N55IubthZ9l3FCf93eGl+/OnItbiZHbOSs4SGTuuJ6lXVfjGrAdABu0uDyRMwN1uKdAN0B3c1Y55kSd/syVpidHj9rMZb7PustfbDGrcEl+SK6uMaXI8gZHXJkuUCt5rYLKveT/QKaXiAiDFQH9A5PMLJ+HgIyLpfAJs1RiS02SeNp43f2ps6/ocK1eewt5PstIfmOV+TqiBlfqTOd34/6koJJhZlZNeijmNNXslKBMbywVLZTxUeMzX3P3twCQLZfHFgDzxdfZN13DQAkdKrpPMbYqHxEvLGq/g4uKGjpOOFDiFVs53Fc1BoAO1ijB3G7jhw5Ts074EI3A9NS7Hy1MEvWbki1lCjP/RXsa7x3pBVhH2n/jhEWscdLg4S5uMyhvpBvac1lhVVznN6QWL3hIOFtI1BwY7
 sYVLO7ll
 oEYqAmKQuM8gZ89TtQnlXTDlh+vE2Dfjtt9iPxuAG0Bhg7B8g7dillPqaDZ9vjXBpiz2o3XcO29VfIcmJMo6ryLxLkLNjlf3qc3Du8eFsmZsG4/SqmLuVKXbIDCxIb82RCRLwejrVmzvYtpM0XHu3o/kOJIYFd7GbzbPa+r4JGaeTdHf9awDB1uebmBKqyu6VLLxZ0sLCy1lJ0HPkK0bNLdHDYIhvoqKR6TAYeSXmw+nfa75UXMt/S2KX+MMJQ/Awim4f7xIJMS/LF6k12A/dcqM/2ifs2M56zjcCh853UM3O0CXgBsEU1pUTCMH7u3ruszila3jzHOpCAm95lsilbsAo23uL3uNuBMnxhWc0pbkVV1qQ0oa1ojm28xIjHQWqttyYiB9QHOq/XG32LpmUvg/gMUlcMGNTbDcOsy3NT6ib62xA8Au30gTcSEVgW69x72P+V3QHGLn42OPSLDOrQmP1I3tVfepErlFS81k1hUOYwEcfuBYHmY0C+rGZylf0fJSMGbT5WxnkerA76/KRr8E+mXDSf6wGIZwDmoKyrLn2K0RSUaINM+G2c9bvQFu9+2kmrND0ekMTHffK448nFfRd1LjOZk/qvZuVfXXqXMFplVZNoSy+j7spGb+19jZHTToe4dpWduXHrNswY/Qb3XBChoHrLCTDBNH7V0noSuiCsnk+ft2sSLmi2PTlRs8yiUMObBa24jfCJA/AVzi+Q9ZNzwC1PqWmyIIkmOslqhXSqrJLuEor5m3UbvLZuKVSmKymTZgd0CRR58g8l9T/lZpr7NCWdKGkk86jnyZ7A5yegHzUmR5A080jYT2HWWXjLV+8MEPmgqELeTfcfuQF62FqCE0MTlMb5ENI9ca7lEFk+kD5kwhSqjhMAafBcWPkscKeA+Okrq2NpQqaz5bESM/7BqbRehe/2T2haEtKDI5znKyhRPRVnSGj4MLC6ik45TQnPsLjmVkpc3+0KSy4RENipQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 07:02:15AM -0800, Ackerley Tng wrote:
> Hi,
> 
> Our next guest_memfd upstream call is scheduled for tomorrow, Thursday,
> 2026-12-10.
> 
> Please note that tomorrow's call will be *2 hours earlier* than the
> usual slot:
> 
>  - 6:00 - 7:00 AM PST (Portland, GMT-08:00)
>  - 3:00 - 4:00 PM CET (Munich, GMT+01:00)
>  - 10:00 - 11:00 PM CST (China, GMT+08:00)
> 
> On our agenda:
> 
>  - Plan for TDX huge pages (Yan Zhao from Intel)
> 
> We'll be using the following Google Meet:
> https://meet.google.com/wxp-wtju-jzw
> 
> The meeting notes can be found at [1], where we also link recordings and
> collect current guest_memfd upstream proposals. If you want a Google
> calendar invitation that also covers all future meetings, just write me
> or David a mail.
> 
> To put something to discuss onto the agenda, reply to this mail or add
> them to the "Topics/questions for next meeting(s)" section in the
> meeting notes as a comment.

Hello Ackerley,

We are interested in resuming the Gunyah upstreaming efforts [1,2,3,4].
In particular, how can Gunyah become a consumer of guest_memfd. Me and
potentially Pavan (CC'd) will be in the meeting today to discuss the way
forward.

[1] https://lore.kernel.org/all/20240222-gunyah-v17-0-1e9da6763d38@quicinc.com/
[2] https://lore.kernel.org/all/20240829-guest-memfd-lib-v2-0-b9afc1ff3656@quicinc.com/
[3] https://lore.kernel.org/all/20240618-exclusive-gup-v1-0-30472a19c5d1@quicinc.com/
[4] https://lore.kernel.org/all/20250424141341.841734-1-karim.manaouil@linaro.org/

Thanks
Karim

