Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 68FE3606A326
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 03:05:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Am+j1+Rw
Received: by kanga.kvack.org (Postfix)
	id 1742C6B05D2; Mon, 14 Dec 2026 22:05:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 14A9F6B05D3; Mon, 14 Dec 2026 22:05:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0875F6B05D4; Mon, 14 Dec 2026 22:05:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D0CE86B05D2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:05:45 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 4F47E1205F5
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:05:45 +0000 (UTC)
X-FDA: 85544727450.22.D98C960
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id A5B8020009
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:05:43 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Am+j1+Rw;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797303943;
	b=r9pzgASFE7KrKZUBwurfmeUM2Mnyc8TG4l0vaG2UTA1g75Be+sH0dxfG7Xc+5yjdpQkrie
	Rly/db+vNiakU1Sx/DRCpwkR6KBXxjsCQqaMfpw/qb/o6mqocywLlQjW697sY3g1lp8Vtk
	x6QhP/MudiIoj6vvn5MPMpbFb44ecUw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797303943;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VHCah0x++SvmH3v/c5e+C9aqcyIdcgR1r+DkxctvPw8=;
	b=j/0WDtkELA36LxGA7ZCNVXX2RtwL7JNUyFziKdyvwa3eQw+d2Mf0960ERf3NDKjXTJzZnN
	7zDLVptrikkWn6TmA5MZvax26a+g2nSGQGdRqT3wFPvrqnkRBZWElatB3xWxBfr+D7F1RO
	HIE7UAbCT19t/Czn8RAI2WLOmnN2rs8=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Am+j1+Rw;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3CA0661F54;
	Tue, 15 Dec 2026 03:05:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2363B1F01564;
	Tue, 15 Dec 2026 03:05:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303942;
	bh=VHCah0x++SvmH3v/c5e+C9aqcyIdcgR1r+DkxctvPw8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Am+j1+RwZdMS1KYILD/xKhrMHAD83cZc6udZXPFwE0ODdOXbuRosqIUEn+sONrj3r
	 KtHTfAxeSyvQ8YzLVweAq4fcRgwpLLyvcd+saO5EU94R3W+Zkv4n4Ud47VTBBgDIx8
	 WiGlzhTOq0JDuq1t2VVETJYZ1BfPPveY+4JazH5tnPx77X6M1Q1uYLxZwi2DRhMmvG
	 0NMW8dSzFor/y4uk9VbKjxKnRbUQ/RD60jU25qPoi+V5lqaotLgAIUP/Xpw1vfisWk
	 fVYRtZKYqbmvGLZDv3G0MpDwDQFaVUKB0MtFghrVNIBZEcA6ZMBcyZGLkZ9mI6n4Ay
	 EVC1rh9kroyVA==
Message-ID: <sashiko-outbox-269888@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/7] virtio_pmem: add VIRTIO_PMEM_F_DISCARD
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sourav Panda" <souravpanda@google.com>, djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, shuah@kernel.org, david@kernel.org, nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261214030448.2826328-5-souravpanda@google.com>
References: <20261214030448.2826328-1-souravpanda@google.com>
 <20261214030448.2826328-5-souravpanda@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 03:05:41 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: A5B8020009
X-Rspam-User:
X-Stat-Signature: uhbw364sa9kf5zm866piajttf9ifoeh7
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797303943-20357
X-HE-Meta: U2FsdGVkX184yWYpfUkET2UCB+asq3smOX4pDdQsA7A3a7+k2ckzleY9FyWuAa/yIAi6xdd9M8eNJ/5q1xYlCZEmnDKrn4UH5rrQqm+/qiQhaUw+cacls7J6BXWjtooj/weqQV0bHgB76lNQZOEwpUrjrC1ZthPznRwex50bG8Li3/rX7MGQr6q66jwlFLV4gAYHGm4WQcUZ1FOiHvfFzR5cxyZlJbc+M3Iq/47m4oiZaYXl+4B0cM4prGCMnqrZe5YVZE8IdI96otdHyKX+b5KseidYqsyg+rKUayBioWow1rcWcntmlWIttvvD6xGAt869l3HFMoiOe2HKluAkGau/OqCZzeu1y3CXMnE7iI9t2lnXKdDy7exPGNAm+L6QCKlpyCvQR2f2uNEeViEgw8CCWjxnP2Dj3Pm2iWs/8WMbOmcyuVZr9BURqiTm9wAuhJMXWVhQMEeyMUIML4kFPPdaBoigQlrRcM0w57vU8CRF/uVzHBgtrF9/rU20krR99Rlw5Qw7opgPEAEXF+g7uPQZ1LstCMHAfy7k4slTSC3pdPNe3Z4SlZbTLqc7M0UR6OpSsmjh6uT2FJ4RAgnwih2R6aNpRbT1qKyD35ZFxaWxkXkcvjPKAj4XohoLsojQFCKVgAorcpzwy+TYQiSBXpDlJum/hJja9x+TSxJxHunzVOESXFBurpAbgMEQcFYgrhcaOcFxk/w+VmBoF8ROCNs/Lue8kAKXR2Rh6Wu6JOQlHn0ux6c+8Ln/Xjykp1f4IkJObFQ8SBhJAAOo2wNF8ujYEHPA+JF4xMbmUGpwXep/mRxEgd5dE50Vc1pxVy6G9W1I5N/3oZHrhCU+x8ND91wM/CgFHyynzphyYLVkS5FVbEgUfTgJqaG8p5rB0oyVZgRClO+wHIXnJMY713OyWV+RcPlgFfc6UkxdKtmx6M410pHx+HNVXwWaZ+npRB3BfzHWIkdPyz+uU144FAY
 1LMiu0RX
 v3fORfYw43XP/X+C9alFkhmAvIDs0ojll8ghkinOlaFoCtjEhhVLFQDg4vxNQ3sMLEAHYpgpaDMkCzJSETYuJ8l9+/C3t3+MutMcxi3BiMMiWuokJqIrmT98ngWBfo5xwtfkbZW9laHcYsS42Jl515kAhLfcyMCNqmM7MdZFRLyqoY1zrZfutImDS8lTUqiHTXefRvvzVtaLL61ikM/Gel0KS9c82QlHktyZPcPn2RBRLxGkJTprzPy1D/jZeDeSj1OtY1yG250EoRlemavUN4zJJY5IF0FyZrdlJxE85/+BPmgPvPMri/43l2+oLI5r49f6QItg+zpkbXFNK+Pg+ohEu8ywrvvJSf1NEKBljwVGXjqG6zJ340xoxT1Iz2tF2OaHM7RN0J096/c6vk07kg3McLSHOKmChI17NAwY+YYSfIF5w/mKWAdmKVuxxW2GyHOg42Zn1IAjj2P59t+Eg1OXq19AM1ZJcxbKvkuA5Hrwr6ETlAs56WVgKBcJyoBqk0YxnkEPQjfnQhVkB0JM+BIrIaU3MqM0DP+objIDumQmx7IEsNyTi/eQUic22BhAw0S1X/X7JNc8QyiVn+58/etOkY2vOnjWHBrerxXZw3/LHK+oyWF0izxoIt3PuWbt84W2LG/LcbjkJCLidUD75PPvQJJL/w+HmOq3a+yTN/5Wir7/S5JCcPzIUW7WwDbcPuOBT/qNYdvkt10odMarEww4nKGJBWIAXEeMoK4DkdJAYnYdEDjIBLUMmfSYczOUr6MaSF8Ev5tIlRBiv2qd0KKmhjtCfS2rtcgZWdJJdU3nj1UK8Nkb8mbzBvGAg5I6C4sCgS/PqXml8Q1iD9XrYKYm2N2aBk+hH8vZZRN02AkoxKTmYzUx6MsN5PwNjPoz/Yq+QnDbiJyy4XoU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] virtio_pmem: direct GFP_NOIO allocation in virtio_pmem_discard()
--

commit fee4db29d1a67c19d11f140c375d37b6e073cc20
Author: Sourav Panda <souravpanda@google.com>

virtio_pmem: add VIRTIO_PMEM_F_DISCARD

This commit adds the VIRTIO_PMEM_F_DISCARD feature and a
virtio_pmem_discard() callback to release backing store for physical ranges
in a virtio-pmem region.

> diff --git a/drivers/nvdimm/nd_virtio.c b/drivers/nvdimm/nd_virtio.c
> index b99679611f5c8..1b13d68f2ca0c 100644
> --- a/drivers/nvdimm/nd_virtio.c
> +++ b/drivers/nvdimm/nd_virtio.c

[ ... ]

> @@ -282,6 +298,67 @@ static int virtio_pmem_flush(struct nd_region *nd_re=
gion)

[ ... ]

> +int virtio_pmem_discard(struct nd_region *nd_region, const struct range =
*ranges,
> +			unsigned int nr)
> +{
> +	struct virtio_device *vdev =3D nd_region->provider_data;
> +	struct virtio_pmem *vpmem =3D vdev->priv;
> +	struct virtio_pmem_discard_request *vreq;
> +	unsigned int i, chunk;
> +	u32 status;
> +	int err;
> +
> +	for (; nr; ranges +=3D chunk, nr -=3D chunk) {
> +		chunk =3D min(nr, vpmem->max_discard_extents);
> +		vreq =3D kzalloc(struct_size(vreq, dreq.extents, chunk),
> +			       GFP_NOIO);

[Severity: Low]
Can this use GFP_KERNEL instead of passing GFP_NOIO directly?

Scoped memalloc_noio_save() and memalloc_noio_restore() are preferred over
direct GFP_NOIO flags, as used in drivers/nvdimm/bus.c.  If no-IO reclaim
is needed here, wrapping that scope lets kzalloc() use GFP_KERNEL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214030448.2826=
328-1-souravpanda@google.com?part=3D4

