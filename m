Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B320D606A336
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 03:05:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDSvhfrU
Received: by kanga.kvack.org (Postfix)
	id C49856B05D1; Mon, 14 Dec 2026 22:05:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C1ECF6B05D2; Mon, 14 Dec 2026 22:05:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B5C7F6B05D3; Mon, 14 Dec 2026 22:05:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 981AB6B05D1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:05:44 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 351461605EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:05:44 +0000 (UTC)
X-FDA: 85544727408.12.B513551
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 86EF14000E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:05:42 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZDSvhfrU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797303942;
	b=J4lAuq+OjM/VL6oW6VdIB0lqpEsP4WE2nAdImIfcfC6nStlhfROc66FqT/ScoVTYxE9P+v
	6B3AdNcqmFWIvGUMI+VvIGtCixIhjIvT+ppEq/tOt8RqZdaJt1xYj5J0FmUFVSyFJNef3R
	KVV5EpCSmgvyLiHKpmeA6KhCd3CO9yo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797303942;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/Zd2Xpv93vKukCrtAx08YCR9lraHDqh9s9nBK8od4Qc=;
	b=qECJ9pHAoxU4Kv9EMg0hMYe/i/gRcF815e+YQu1utLZi5YE+6lSURsYVpFHH+Go91bDAZU
	fMyvg3jbE1IU+vb9EXkwm2E6xWGzxT44pzICAB22gseuXfIN34dPtaz6h0jlWSnhGEChnq
	+quBTeHewVb3RLgQrE5vjLSBZ4tS3ZQ=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZDSvhfrU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F022961D26;
	Tue, 15 Dec 2026 03:05:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D99A91F01564;
	Tue, 15 Dec 2026 03:05:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303941;
	bh=/Zd2Xpv93vKukCrtAx08YCR9lraHDqh9s9nBK8od4Qc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZDSvhfrUGABeZUPJiK6MBix50Sd/1prZEWdHqaHpvWigFFh9A0dK7q/UHrbMrSUOl
	 cWvdDkzoWktMHGc9NX0sk+76fAvddmvLcW8KXwosFjEcMFS0Rg4Zj763jJD3j+QQPM
	 nFLs8hB44FRGNGstU5nFML+esmLe6z7uUyq0st3qU0ZRQvXPqy9oIeDtKLbVdFF5/5
	 /LJIR50FwUFuehVmHhOiBKbN/Q8HLQwl0Tf9Jn3lKPfNKswP5HnSBkfxh++YkHd8Ku
	 wighbVgkNjAz4/XNKifFUW1g1joiI8m+zWS7HmPXSILpPQTWdd+dSFO+droy9QSvps
	 kILJJ567kuG/A==
Message-ID: <sashiko-outbox-269886@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/7] libnvdimm: add a discard operation to nd_region
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sourav Panda" <souravpanda@google.com>, djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, shuah@kernel.org, david@kernel.org, nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261214030448.2826328-3-souravpanda@google.com>
References: <20261214030448.2826328-1-souravpanda@google.com>
 <20261214030448.2826328-3-souravpanda@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 03:05:40 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 86EF14000E
X-Stat-Signature: d6eo74y4ztzmthtbx1pzfmznxdr5btaa
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797303942-75888
X-HE-Meta: U2FsdGVkX187GxoD7nkUVVs02a+seSvUMA9us9BOadK5WxglfiuNn5P2TsEMLtOs14KIrojCx6WhQGEyJE3Z/cj98Y+f8V3fFSF2yfKzNkisn8s6SYucdGrJ+BLZmRHCLuuegwDiQaLWn22mwoxh19Jl0USteOu8r86pXFBxpN/aDNAx0LW1nz36/G4mmB5+z9F0viGDmNNqJfYo1CvUP7/1TXHw05uL8x2wlWTqWjv0ES/8gzgp57FfahXI78MPdyCrYubF/sDVfqDdtuoamPng9MhJQl4p9YmiOewKY6krUNR72Ki7WAHyQYTkNtg+zYZyzKkJfyh3fF5aQRcL8PMLXFPqCj6scX/TkrDpepsYXmOExG14vRAdvflNrLUcyeZXC8G6YfFhD+P/caiOULMsvzxi676OsoSdCadfX132EDE1Z6UgUAQrKrKIfBUM6UnxPtcuNUGnWgq2jlAk8AC1fwSSlpIKHezV6m5wPkaHOnQ17kQxX39YfQwBjbpSxS12CwlL3S0Z628k57p3W57j/FIERvK3bljN89EpbCLhg6c8/Oql3SLUFTXnWcHylQq/aTCymqm/7Mse9vPIt43SkMVNnEmisDkkyfu3O5EXKcLmpKcSEcvf+FNtlzJmn/RxJbJlnSc3Qo1T5i0obF1Rw6AQpTm6htpOKHddNdVbBD4uCznZFhFMqf7wv8CZ2j4Bsd8SWG9l+CLioqb7qX6clUWnGF8B4PCj0BKZRL4orLeqxcExCiuG1fngVHerBkKNkrO7SJ9rYz4pCrod2sc4aMfmpuHaeoBmKXH8XHNQolzZvsnCJeu/xfjQ9I0w+SJ1mOjDfTZCqysDr8hYNWDjP81/1RTfkdxHgOCBonr1VxbQdOOlnTHcf+DK721VTtWsx4XBDyuasgV5gh8mcykrFV7cqsA/5/Xq1N/VDI3LcXF+cwW4MYk/py841rICB86KTLAe2vy2uTt20FH
 PEpS1W9j
 i4I8jldzbT4XkSYNYyMfmdr8n8CYgNXLL9od1EF4DRwVtj439p7fgQ6cCFdmRlB+AsDE6F5JiB+BhiTom58dXLX7JMZsU2xAS/GBloxn9n/jlydtRKLT791ns2VUXVa5mvpNSJbiU7w0k/DVUr10a8W8f91HoO4pTQSTi0FUdiYujygzQ2p3FfHkrvfltLA9XidzhZ1D+yg4elYp9an3V6taBUhmT4Yuu5p/Hc76t1n9Xgs2mFEwucVWF31X5om1rZMAkE34KIvo7eRZvlhex9AJuYq1sKFX95Sq5FpzKpk7oSrWXClm3ccpn+YJuTLwcEaL/ebBMPUL+kEkMcHbk0z30WDGpDbYjR39+uxI+Y7yfiSJ2YWSaDYkhNyFU/BxIS0lLWLaL2KsGWlLpDm5S2r0CqqdXNNOggmOBld5b/ug3j5fMdZONfyWaYymjTtp5uJKpH/8TY/NuFGIsm5SoKC5kpR1iT/4Z7fy9moO45mUgW9FYHscL/YFp1kbHLyncV4h1M74dQwuRcOguai4bl9NeMEqYDFKE5AzLnPJaWqPmmQCccxA0amoIeFWRTxpFldg5WMU++CkywXVzg5s4E7cFcvTZHNVvyPLT67rBvveSFfpi4on/xcOqKlXc5BxpAyHG5Tskgg+gSQEKUR6rXX4z3dfWIXp3+tqeRbT1lapaTkGvoPMfuaSHUOO27u/YXvseqk49aTfzHW4a8Agcu3UszSOpLuFhmBYD2E4TPJjEEMyimz6PtfsjOsugaSubUzXx+jPZEIG8AXtHdV2315YKp2BvhyHkfT7GPmFOoeAMsDC99nx/Se7mfFpp6PvT/tncpu69PEjgZYgu0j1PHBiSPzkSjU+OR0xvnlLBiQpaApckjb9Hu9q3w96V5p+xq++HwyqRig/rh80=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] libnvdimm: unlocked data race and TOCTOU on nd_region->ro in
  nvdimm_discard()
--

commit daa9f2828153e1920f49ccd3e19d91e2d21b10d7
Author: Sourav Panda <souravpanda@google.com>

libnvdimm: add a discard operation to nd_region

This commit adds a discard callback and discard_granularity field to
nd_region_desc and nd_region, along with the nvdimm_discard() helper to
validate ranges and invoke the provider's discard callback.

> diff --git a/drivers/nvdimm/region_devs.c b/drivers/nvdimm/region_devs.c
> index 09842ca681107..f248f1f61010a 100644
> --- a/drivers/nvdimm/region_devs.c
> +++ b/drivers/nvdimm/region_devs.c

[ ... ]

> @@ -1173,6 +1178,46 @@ int nvdimm_has_flush(struct nd_region *nd_region)

[ ... ]

> +int nvdimm_discard(struct nd_region *nd_region, const struct range *rang=
es,
> +		   unsigned int nr)
> +{
> +	struct range region =3D {
> +		.start =3D nd_region->ndr_start,
> +		.end =3D nd_region->ndr_start + nd_region->ndr_size - 1,
> +	};
> +	u64 gran =3D nd_region->discard_granularity;
> +	unsigned int i;
> +
> +	if (!nd_region->discard)
> +		return -EOPNOTSUPP;
> +	if (nd_region->ro)
> +		return -EPERM;
> +	if (!nr || nr > ND_DISCARD_MAX_RANGES || !nd_region->ndr_size)
> +		return -EINVAL;
> +	for (i =3D 0; i < nr; i++) {
> +		const struct range *r =3D &ranges[i];
> +
> +		if (r->start > r->end || !range_contains(&region, r) ||
> +		    !IS_ALIGNED(r->start - region.start, gran) ||
> +		    !IS_ALIGNED(range_len(r), gran))
> +			return -EINVAL;
> +	}
> +
> +	return nd_region->discard(nd_region, ranges, nr);

[Severity: Medium]
Can nvdimm_discard() race with read_only_store() and discard ranges on a
read-only region?

CPU0                                 CPU1
nvdimm_discard()
  if (nd_region->ro) /* 0 */
  ...
                                     read_only_store()
                                       nd_region->ro =3D 1
                                       device_for_each_child(...,
                                         revalidate_read_only)
                                       return len
  nd_region->discard(...)  <-- discards read-only region

read_only_store() updates nd_region->ro and notifies children without
synchronizing against active nvdimm_discard() calls.  Because
dax_pmem_driver does not implement a notify callback for
NVDIMM_REVALIDATE_REGION, nvdimm_discard() is the only read-only gate for
device-dax discards, so an in-flight discard can still zero backing storage
after sysfs marks the region read-only and returns success.

The plain unlocked load of nd_region->ro here and plain store in
read_only_store() are also a data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214030448.2826=
328-1-souravpanda@google.com?part=3D2

