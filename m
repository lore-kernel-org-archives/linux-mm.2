Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A7982606A331
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 01:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W53zQzEm
Received: by kanga.kvack.org (Postfix)
	id C668D6B05B6; Mon, 30 Nov 2026 20:24:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BEF986B05B7; Mon, 30 Nov 2026 20:24:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B06096B05B8; Mon, 30 Nov 2026 20:24:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8AE8E6B05B6
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:24:16 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1B8A080CCB
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:24:16 +0000 (UTC)
X-FDA: 85493668512.13.63CA907
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 7EC704000F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:24:14 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W53zQzEm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796088254;
	b=3qbJJZybEENqXHI2YjNW/A8nY7SFc3f98lvR58AkxYcs7sJ3BUWKASBp0I/Yw/nCten5jl
	LmoB7yoH6bqAjCb6XFwL8Ph2IHKlcEO60bsW6u9qY57XiVqsUrv8eeE0CCWbWs0Vzzujfv
	KKQQvHJPAaPvyGcWdna4pfuYKq8Q4rg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796088254;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=656ncrlf5ttXkHiBDvrzhRvo9gsv9CQC4MurTqks0/k=;
	b=JXZKJt80tprbAKZOLFJk7EPqrqSUq51Dvsu7sFGmpyZebigFNF21tE7NuMUZcoGFpHVv9W
	yuyKlNRKMDMifcZrn6vE2klNEBb5iMG+X7Am8ma97csggWeZM6QAyzGCZLtheQ5VVV9LZM
	2vX5WK8WmzcvAA7x+xC/h72LhOVwRDo=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W53zQzEm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1654F60122;
	Tue,  1 Dec 2026 01:24:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B80451F00897;
	Tue,  1 Dec 2026 01:24:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796088253;
	bh=656ncrlf5ttXkHiBDvrzhRvo9gsv9CQC4MurTqks0/k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W53zQzEmXqTMBAOhmPvfqwqTpBCAifJgsx/wth9XWj0sEiu7eqTV8NDsIPiOGIpyF
	 DVSNPcyN23aVERv5gl/drTGTYQb/9Mr8tkEq4oEEyDeOKMu7ycZ3keXOUBiBWRpzLA
	 /DJQDq0VKUJrWtbwdjbKtNGbbDVxvMLj3ODpB+IV2ia16iZ8K1b6mDViWhXYQ+0Lgt
	 5wRRMingHkl+v2VRTNwKEaiL9jUq6Y5Ti0YZ37A6hBejuuWGkSnVZnuZfMjzi0/97k
	 pdx41+lRDB+Ti/sBQMh3M/fxav46N40Y6dqOZoDgJt5OvU0o0utwiZP73DlZmsoT99
	 YYLHBIVlKFlGw==
Message-ID: <sashiko-outbox-242330@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 5/5] selftests/dax: add devdax_discard tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sourav Panda" <souravpanda@google.com>, djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, shuah@kernel.org, david@kernel.org, nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261130012354.1894611-6-souravpanda@google.com>
References: <20261130012354.1894611-1-souravpanda@google.com>
 <20261130012354.1894611-6-souravpanda@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 01:24:12 +0000
X-Stat-Signature: 8xgwudweqrymypkngki9xztthcdr8w7b
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7EC704000F
X-HE-Tag: 1796088254-513653
X-HE-Meta: U2FsdGVkX1/TGC3vtnYhBrJW93qYzhKmnvSNufwpdz8DQEQ0RRaWStp2R7hk4XhAn3FZwnHjshbhX4Vp+J0MNr8xolxAMBqtk6DdGWT2kGV35mh6v6EV3PxoYF74k+YTTBjaHLhlVOKN771ff/Gpv1LxStGrbNDMdILbKfQ+xLGciPozrjIgr1MUDkekPsncCyeiTPUmre86acYFv6bXnfRLIoGUQw7EuOTEfaoUb8v71O1NkFFGJEXjvsGz3IsScRbYuHJMv4URenduqnbF0/ZEVcKERMBbbiGtf90S0pup+qEHSTGNNtQUUQiuu5T1i3h52btG54S40VXe439pHd43KtK6L/MS1kslnQK9hjlQ8y+9Hf/EAQ9PdET3WLJgBm/DAUtZxYBGE5ajy8j0Naxzhmf5GhZuxS47kkTFpqtHbGk+h2wRWrWuPj3HoC/YbN1bmkUIbtMHkAUj3WvJY4xKSHD5n9RBMgr2mRMfVzPlM5H+RrmbnMzzygenE1Uh6WQ9d3mMD9hV6IUsmE4mdW+/yyKa8eG2xH76FTCdJ5bpPM5FZirbXy3SZi0lfp3nMzrJy2CuGAs2OHBuc093uWlgAv9ezlyflMnzo8bW+6W7KgiXPvaKmuxZ0h2Deb29F9sIEIiLIl9pyKP7hEuuLdRJjXQmXhsjEmaUKUCiJVF6cGLSswMtqPp/14xIetkFv3XTpGB3qW8j0/pSTZ0P/GEvsVRWUAtZUrOb64ePevdpLzdZsslHLxp10RYv/cTOAVRANOL53KPoANhl+VQyohhUpEQ5zBDHNtWCu4cf1FO5Juk+4HCzs5DtkbCt2yMwGVKTfpJnVtQddGUh4a0oNW0Mmr0g0BuAXoduMyi9y/VnBsa3CLogfh+09hzBcXScJXopoNXvqbqQ2+hEaRKA3LXmlscjxwGFCDdDFst1RXIMCVTiYL7UXl1bhpashP5NLnmvcFG1zXY/C6k6M4k
 eb0OpVi0
 Gm9n3jennhiiiwLJFE+M3ThT7J5zAU/iJJmI1vSK+VJJKh/0Vu6mdZbnVA6hu6A4vslD6TJhPeFbR7pxils1C5AlwL9XTzRdeFFG+df3TYN+Y/BE7/jQvDwIH+GBK/9rTyY4tYV9Y3ykLd+wLuNQtq0scoPvThGLz1jxkjuOYjUn/YshXGSUTpDErR9DIiQ1QQMlLXYXGryErbptTlps5wEKSuLkY5fXSIVvUjKm3zDKgN5oz+Zh43cOcepp3zgROV9mZL9iN2XQbehKSUvJdpuH7A5k2Gi9idFeLDsHGYCqTL8TfYWNUx0hI/mxC28RN7TSHqGJWIRQDH/DEQayJNL3TXTRPF9U2Kp7OxV4lOpJdhdp31+4Og+KFFoKhrQIZcEg/FAN2TKcD1n09zfCqRUXUSUbyUonfauU+0a+02Qp7zEWgQko6s8iwCQ14PDZ27i69SNlaOeGyRmgoIWrLDQieD3DcIKGCQPcaHIQ7HKoTWgHus6GKAK/NmXWlKW3LDkTVtMGZ8aJ/hlbfyfhmuoXThImSjFACwm+shhSJpclOpQFVPEwVxqNbH4Qvh8KkRk556eG+xQcJYbwMSy7gCVDOlix7sBxNt7RaR7Wk35vKWbb1fbc4oHogzxe7bLM7cEp1w+LJNNLCem0Zt3abZD3R0fytGVgE8cmKQ0UguWQQKcG1OW8Pcq5doRKKGGFbcCeHthgoYtLnsSCFWgm4cEfbjZ98XaUepH2gtWGfxq8/ziB1QvIFf5e/mWPYFzO9O+o8X/Py4ztur4tzAIzGFP61Qr0FVnIZ9tiXzGti2sInKGkQJ6R9JK/2gC1iu4JqebEL71rgByYdzktwFXzzkBYw+wlwZIoD/X8OgaBPXAklKnW19bQn+K2r3xbXw44RG06w2mArrOC731qHyaEJx17PbiSEc0yvewHh5HF6oy+AiOEDbTlWee0vWg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/dax: daxdev() defaults to /dev/dax0.0 without
  operator opt-in
--

commit 1e1297c97ec7f971120dea46ce76c41dea821f58
Author: Sourav Panda <souravpanda@google.com>

selftests/dax: add devdax_discard tests

This commit adds a kselftest for fallocate() hole punching and
madvise(MADV_REMOVE) discard on device-dax instances.

> diff --git a/tools/testing/selftests/dax/devdax_discard.c b/tools/testing=
/selftests/dax/devdax_discard.c
> new file mode 100644
> index 0000000000000..4fae31b186d8d
> --- /dev/null
> +++ b/tools/testing/selftests/dax/devdax_discard.c
> @@ -0,0 +1,250 @@

[ ... ]

> +#define DEFAULT_DAXDEV	"/dev/dax0.0"
> +#define DISCARD		(FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE)
> +
> +static const char *daxdev(void)
> +{
> +	const char *p =3D getenv("DAXDEV");
> +
> +	return p && *p ? p : DEFAULT_DAXDEV;
> +}

[Severity: Medium]
Should daxdev() skip when DAXDEV is unset instead of defaulting to
/dev/dax0.0?

Because devdax_discard is registered in TEST_GEN_PROGS, a default kselftest
run executes it automatically, and discard_reads_zero and
close_preserves_data overwrite and punch holes at offset 0 of /dev/dax0.0
without saving or restoring existing persistent memory contents.  The sibli=
ng
test tools/testing/selftests/dax/dax-kmem-hotplug.sh skips unless the opera=
tor
explicitly opts in via DAX_KMEM_TEST_DEV for this reason.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130012354.1894=
611-1-souravpanda@google.com?part=3D5

