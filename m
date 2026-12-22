Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1489B606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 21:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fl8Pbt2I
Received: by kanga.kvack.org (Postfix)
	id 104AB6B05B2; Tue, 22 Dec 2026 16:58:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0D5D26B05B3; Tue, 22 Dec 2026 16:58:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F08256B05B4; Tue, 22 Dec 2026 16:58:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BA7976B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:58:28 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 073D180333
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:58:28 +0000 (UTC)
X-FDA: 85572983496.06.C136F87
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	by imf23.hostedemail.com (Postfix) with ESMTP id 148E914000E
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:58:25 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fl8Pbt2I;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.51 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797976706;
	b=7Kof79URFOp6D55qJ4Va21GjBavp0VW0v6U0Dc3IngSFBZfbRi2uC5FAGJ6JA+e5fXWWo2
	SmB5bNPEC+z91kPDx0bPPHWGVDCHiB5BLjylGimU/P74aBditYLFo+Eq1VQiOIDScIy++X
	df9gPI4zAnMjQrE3VT4VB65mBQUquf4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797976706;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nSRP56E2Wvufy+fYADamp8Sj8Nng+wzgRDUNjgcODsg=;
	b=hSzmsxC1x/nnP1eFaXIvnxoo8a7ohm7jZcErQZvGnrUpA10TKISSBV8t2nUut/ZAYoT4ts
	3wfUeu4L4tAHxjJ7v6pEK6iaTYWqgEtY3a4sMvAW0OQAuup/ta/Wgs0PrLxB2svr4r13YM
	DstelOEv+65vbU4YhPoIrSaQr/8GONA=
ARC-Authentication-Results: i=2;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fl8Pbt2I;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.51 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c5ad0c9d86so671720e87.3
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 13:58:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797976704; cv=none;
        d=google.com; s=arc-20260327;
        b=RFGmfKmB8YYK9xIp7q+flv+LV+HXhePnMq/KTbwPUZedXUOb6LTleXc/zFadQxqfe9
         uRums/Tfit+v8luCUICFPnwfHPmijcBBjdEXooTSSvmOBsUTADt3FjG9MUhu6cRinrVE
         L8UZ3oR4pZFjw8fE1uCt72aSiauigI7W6+Yo2Zeo9/tyWYODpIqjMwNx73k3AzGd3cSw
         MZazfQ5Ltec6MnBOfLgoOnUxVRhia9E82s+f6YmaF2DErHnI9e+YQcd1JzmyURYryVLS
         MP+h/4NisRolFR6fqNreKQVYYX4mREKT7cghwxJawaRrYOuncCsgEzNLnuQWdIBcl5nc
         t9ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nSRP56E2Wvufy+fYADamp8Sj8Nng+wzgRDUNjgcODsg=;
        fh=FcSXd9SePFtlYz4CXsNTIVYXSWKeuntkhgHLpwjpoBQ=;
        b=QuLZWPAYKLJR9pMZzQilVJQFIYDrndKXhTYKDOupX4HXjaqC6UybFoUt4S2Bim6Ze0
         WtYYwUVfq1vIOen6VaalxwUI/lTHe3tpQ17N90bXHW7lmFzqDqF937wF2rD2Hc0ks58C
         T+LMCUSd8xvPgiKJFBd2e9hwe1ojDd1KqT/V3WIktMU2DIcQBlCLC4SBnDwD/bT+/PuO
         yOchvmctffCBLTc62bvTXI9W3OaMAvPTjswYWf/mhqQySJ5a8UQMGRelfYB6byEKX4gh
         QQHj3e6uLQytjzX4rQGsWsbE3tuobXo/AjamWENieWjEQ4WMBhpraP/7gxt4pajCvMtB
         TjIQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797976704; x=1798581504; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nSRP56E2Wvufy+fYADamp8Sj8Nng+wzgRDUNjgcODsg=;
        b=fl8Pbt2IDWWJ1goJ9FpxriMhasEH68iQ8WYtn1H9BYvgTvYer/S/SuAeI9Na3ua8iC
         lEjtoh0pytXHY5EITufZ/Fc9Xlmiu7skPhwWOP7NQqSXaYCUuaUz35PFez+J3apWFT/x
         m9k4gT5WuhfU7Wx7gA10oM2dtz+PyKS4CdShH1smhMw54BPbbFPI7MrYc7g69o34Zccy
         Qt8TkdnfuXjEHXrHZXy3k7odxPNAl9G32wtQBXvc/2ZPStnZ9MhfDwzFV09Fh4CefouC
         jz53GtpEHZEZYfF+53NRbdgXB4ikXcqXdoQABfcAe3YgeavltdLkd+QZg9lP4BRsxr4b
         Rg0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976704; x=1798581504;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nSRP56E2Wvufy+fYADamp8Sj8Nng+wzgRDUNjgcODsg=;
        b=rVJcBneN6im67f+5yRP1VUgp2Lt9yWGA5G6qprN/xPfJOx70dVKx8vW6ZSi6K13urV
         fo1wTS/zVCDbV9QhJudsEEdmFXvTzStRr989r9/uilZ3LA2uBTkFEJwKw6U61zJh+tN6
         twWIiC2SuNgzWEtPWzjyUC82S9QUf+/l1Qm1cZpsaJAlYZKGGzidJV64ssmvxEqcLaxo
         RmgdENoBfEcW9Exso29RKr/t0JCTWZDdDEzS4w2OBpexw/A4k2zZp5EyjdaweUhdNmpS
         QyQD3uiK7j3oJNWKOCRquzpBfwy9CaDk7TcWhRo+ObBc9pw+myupia05ZL4g4RqZ4yNe
         Wseg==
X-Forwarded-Encrypted: i=1; AL+hErH1f8rpncpIXGWyQ8Wt0A/u4mC5t0r/lftpT3sniAZYV/gUKaB1X0idz9kLFpifuf0LeFmKZWDMPA==@kvack.org
X-Gm-Message-State: AB4q+uETMl8vcTWqdRmn1cIKS3wq9cQzaIB/qa6Kt8Pt0PNXnnCHZ3ag
	1oc2s2M152vaY3roYt6l/wRgV0xpdaHo8Q2nFOqPSueoRdj0KOB5BTVnNrAa10oi06X2HMO+zOS
	HZUMbdKb0AwWkzZsfnHOaZFz7cNILAlw=
X-Gm-Gg: AZFdTZcTh8pCOK91zWTsQF4O44BuGVuhx2pdt7nUiet+ti4hQonmy6mWa0oKkMW/ufl
	nmS1Ej3f2m9Bc81M5pyeNjO+0t5xvxYY4m9+v+8Pdm8P5LEFbtNRO47zBiOWDpzWekfjwZ1AR0k
	mNqURoRJ7EvWL92jx4KyEQOrK0Att1yjlwbj8xT3r6CZ3XLlw5yPf8h0FeSPXMdq9F0VtEldwMA
	k1TGpzue8Mr+ize2MGX+B5HE3sFfVCdQFC27LHCwQOgHOvHt9tEu14huMyafoOUSCB8TG9TFFw8
	oVpPg4zmYe3kZ53y8K2zPVdV63ixsPPARWRf0UxXzyyQILsqKpRQFZ2MB1w9F+0R5BzzrOZEX9U
	Znyx/+KNOMsc4tbP9j986ztu9jzer6nSF9z1pxCuhHLsvPPepZs2iL2HbC0JANdXnfy/UTzbxKq
	pMwSA=
X-Received: by 2002:a05:6512:2286:b0:5c3:35fb:5679 with SMTP id
 2adb3069b0e04-5c5a3d06b04mr658697e87.37.1797976704296; Tue, 22 Dec 2026
 13:58:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
 <ayq3lrKLGJKSF6eq@google.com> <CACpmpofnM+VO8U6XbusUmezbbW7hi4Qz1TQnmTGPMbu1OTpRrw@mail.gmail.com>
 <CACpmpof3GSNBFZm03wOGsPh16cspDrTmqq1tt0XNgiC+Cf-EAA@mail.gmail.com>
 <CAO9r8zPnMrOodssRw2vw6DLW5R1S6sKOxan3g-ms3SOR=fEXyg@mail.gmail.com>
 <CACpmpoewrx1gjBJCJXk9-cYCuuUAZhKKcz_qGAzX3D6NaQ6ODA@mail.gmail.com> <CAO9r8zMAvxY50wEv9BRNGvTS6-+izXtA1DxVRE3LJKPrc5_xrA@mail.gmail.com>
In-Reply-To: <CAO9r8zMAvxY50wEv9BRNGvTS6-+izXtA1DxVRE3LJKPrc5_xrA@mail.gmail.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Tue, 22 Dec 2026 13:58:10 -0800
X-Gm-Features: Aa3M54qFPPkO2Q_FniiPGebSyLJY9heBnOqNMB2Y4Cz2OVHj9rS7-KTQjMeHBrM
Message-ID: <CACpmpod2KGWfbiVc0vSWunuE4yzVpwMxn0F62MzaQ3hheYHUuQ@mail.gmail.com>
Subject: Re: [PATCH v8 00/10] Batched zswap_store() framework with compression batching
To: Yosry Ahmed <yosry@kernel.org>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, baohua@kernel.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 148E914000E
X-Stat-Signature: kajrn1qfzj1oipfqzxap5yo6ict17i9i
X-Rspam-User:
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797976705-763866
X-HE-Meta: U2FsdGVkX1+d67GzU3H2VvhLzrBfajKZHMmhzJz1S1HqLI59w+6eadavNMPqg+wOwVk4TN+y1h7xTq1r73eBCSQ+0iXgDYCOq42YJWpFyPJ3d59tkyrjgZM9n6gtCu5+mCJXocYbvwRPMsZkj/pNjdkS5UrmPKGlanR8K8CkWR0iA2F8Hd7WloWy/+vILeqfs0W7SPAqdGGlFZZPvCdnII5kI5hqVZvAdNemsFa1j9T+Dee992gRO76vA/kYzTZpqCvcuMXyXU+LABNjNxMKr9V/BLQZF0w8XjLetH+AY6SqlmrQoGMPUljYu4NWVxfzhKDwYc3gt6nfISo/imFNCkt0G/mL/3o3mZFlPilV9I1Qgvrr2uH1qvx1Qvjk35THDZBl56YSXY9rfT9PqOQslxXaPOF6MEU+e9PwrQEFhifscU/QNI4zLOllkeCn01ojl8uI1gGvYDP26UhNDVH9I7yc7d6+Hq2OYQINg19GSDX3eOSXbvtIeKW6OhDiRb+Gy6a3/h7xAZ/KT+UP1YAxBgWaQfAV/Fcdhas1GjKvwj3HlGoinH5LuKD2gzR71PVMtpwZ9CsXDnPSznq+9FDZj7qgd9+LCCOnkDvp/8FHzoE9I12J/evEg/Jq2ploha53EVoTjDCHrQqb0HvSXGHwWOYz74Z2VXh9VivhRK/oU5CvdCsh+ZO8EUVCEBCodaLW7CnbR3fBGKLwRprikVaExNl3FHoFPiFBjbZassRy6uwRPDVwMi9FcmbKgHwpP7R9HK6Ugq7fH9LPTLdHVNKpIJHK36vuK6tGJK8bMiPNP1t2X4Bdj0lfzUp0EJO7TSvRYyZhvMRxsC2E+xwBomBlrGCwlS6uNbfMiNqIgs1q1EQlvTNGN/uGRYvS22ATWJ7wK/KIs7JT7aaYuY5UgXj5t1WWB9Wjmj7XHlXLOLuJVdx4OPuHTZQ0wwdIjdTycG3QR7UA/WbBndJdgCL2jJT
 8AIrGcGr
 iW1juJdWOVvX43WW5fhw/DYW0tPEVdnL4R0AQahhVV9fRzIqO8xbHq4uTuVstZDqA65bGBLotQtlzeQwBd5l8uO/ZxXLbxARX9rd2Qnuxfh9lKfgPDVbJ+kfuvy3Z8WXtp17GWK7n+8Jehvr0A26LTMMh8CEITEKQ6nYH9K3De0WoIVD9d7/P9y5bCoT16kZIck87B5vZXB7ecs5jJdYFwSxUDF0VFqcdKv/HkVqolo46BvFKEPJytyMVmIOAwZZycUtrIDzNP7jVCvK/xk2Gi2aXWUS4AtuqoNuYE3Xstkiio1LKDw3jNfMQJFtnAJgB+qbzLt1NmZmYOFzxJw+1o2ntUwRt0wRDXJ28RjG7Rn/witX0Ic4pjqN14aCqFNb9hq9ySgoGQtUlO4Yp0cjikbpsoLcMmHDjODGSr3J3s4h0mwYi4TvJGVfvUZhiMXdzRVXGVT+sOwhopS/QlHIH7DeJDkss/kn7C8uyWjAjOGmFLqQ9d990Idle6zI6188Eew6NXhcCTfRQ0fYm/VsXvs8tBmk2P2hJyrkR/m6RyR7EBWlSUHTgYszOpqqtcMD/Smlj6VTidu9G6DPUHSu9gyHXRu490DHVP+7+x5yYAVQX9NWddf/hxvA8QRl7ctCP5LBGpji8kaHifRsQJ8Lj7LS2wAHiIVoO1H0+5WOoCJv9BbGniBAjBe2R3Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 1:37=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> > > > > Hi Yosry,
> > > > >
> > > > > Thanks for sharing this. A quick observation: there is a signific=
ant
> > > > > slowdown in base metrics, as compared to what I see. Are you fixi=
ng
> > > > > the CPU frequency, if so, can you share the frequency at which th=
e
> > > > > cores are running?
> > >
> > > CPU frequency was not fixed. I am not sure I have access to change CP=
U
> > > frequency on the host, it appears to be firmware-managed. I am not
> > > sure if fixing CPU frequency would be representative of real setups.
> >
> > That explains it. For performance benchmarking, the gold standard** is
> > to do all the following to generate reliable apples-to-apples data
> > comparisons
>
> I don't think people usually do this for performance tests, at least
> not people sending patches to MM, but I might be wrong. I also don't
> have more time to spend on this. I did reproduce (minor) improvements
> in sys time with your series, but they came from patch 2. I don't
> expect this to be different with CPU frequency fixing.
>
> I won't discuss this any further. Drop patches 5-8 if you want to make
> progress here.

I don't think this is a logical or data-driven way to proceed, given
that the v8 data I've posted is with a sound performance benchmarking
methodology, whereas your data is generated from an unreliable
performance validation methodology where CPU performance can vary
unpredictably, which affects *everything* you are measuring here (for
the reasons pointed out in my earlier response, based on the LLM's
recommendations).

I would like to get inputs from the other zswap/MM maintainers (Nhat,
Johannes, Andrew). I would also like to understand if there are
fundamental disagreements with my performance benchmarking
methodology, as recommended by the LLM.

Andrew, are there published guidelines for performance benchmarking
for MM patches?

Thanks,
Kanchana

