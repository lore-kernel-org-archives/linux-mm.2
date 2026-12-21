Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 641CA606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 21:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNT7qXHj
Received: by kanga.kvack.org (Postfix)
	id 82EB26B05BC; Mon, 21 Dec 2026 16:42:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 743AE6B05BD; Mon, 21 Dec 2026 16:42:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 60AF86B05BE; Mon, 21 Dec 2026 16:42:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 389ED6B05BC
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 16:42:18 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A3CE5C13BA
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:42:17 +0000 (UTC)
X-FDA: 85569313914.25.98E86D0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id EF75940011
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:42:15 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NNT7qXHj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797889336;
	b=X3CI3ZzqGZ+xPbLQ0AZBrRdFV1cOjdwWT1QKDAqiyyWmOQpulMmGcQY4E2MjrwI2lRlZlN
	JiAjkJsQ9C6ZS9JpAWsq6vt8a6c3ZsE1fIOX+Zdc8AICoPeKvYKqQx9Z98HbuFlebgI706
	S2Di7eKhI3e4+tESwfdCgWjWbKUnbPc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797889336;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=abmzXizZ0m01vbetUpJpbf0Zj2ihHZtPXFTBTsvxEsI=;
	b=gQPdA+6kzRJuGwp+sDHwCV/0XvzWTQLZppjo2wIVoIUwdSKKTOV9LbdFd+q4OnI8EROjIa
	nNNQqIm/ZLQ/ct8p4ig2WzrkYSF2e+1VaHEaHtHFwy/d78BzvXu0nhK8CkPYWXdYY8aeMu
	X+FwZhvmGN218GaOd2UJbuTC8SiKJSU=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NNT7qXHj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 32C0340AFF;
	Mon, 21 Dec 2026 21:42:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99CD01F000DB;
	Mon, 21 Dec 2026 21:42:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797889335;
	bh=abmzXizZ0m01vbetUpJpbf0Zj2ihHZtPXFTBTsvxEsI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NNT7qXHjUGHrLM8RXq2X6ihw4mVs9cxbMCccPeJqu/9Zqx0fecusAzBNmJmlXYH5M
	 v6uiHk+z6lZiWSfq29GlSSMCBRDSgDtZxfzBZJ/P+EhfGff5eusAyZ16h/cvJpmqj0
	 q1KarqHi/tDEEvcGIvPIw1hQJLmv+Sf7FIRUNjUtzmsrK7d628xC7QUYUG1m5e1jSJ
	 K217lwYtrCbp9fjOs6Z2BnsxdnQ+moF0+bsPS3Tkqk4tS9ln9NGCgt9AtdVx1SXEKx
	 XNeeU/0l8l4X6FWFlOqf+yiiQbc8KhQIpO/h2DJqcA0Hj2jG6GTfYAx0BeEGC/rxM5
	 vdh45EvtE8v/g==
Message-ID: <sashiko-outbox-283357@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/8] selftests/liveupdate: catch incorrect file
 accounting across kexec
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Pasha Tatashin" <tatashin@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Pratyush Yadav" <pratyush@kernel.org>
Cc: "Alexander Graf" <graf@amazon.com>, "Baoquan He" <baoquan.he@linux.dev>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, linux-mm@kvack.org, kernel-team@meta.com, "Breno
 Leitao" <leitao@debian.org>
In-Reply-To: <2d32f03a657786e0bd80ac64b6723c9ec1b9a1f0.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <2d32f03a657786e0bd80ac64b6723c9ec1b9a1f0.1797802756.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 21:42:14 +0000
X-Stat-Signature: 86wr3m1b6z6f9sebb7so3qjo1ck81888
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: EF75940011
X-Rspamd-Server: rspam07
X-HE-Tag: 1797889335-464420
X-HE-Meta: U2FsdGVkX19SXDkb8wfV1KrWCUlIM5bBq/rmpJmwubKarXCfCnc4vg+QLSZntlwbhB+pasZELC7LVNzwnpGSH1xNbY5m0GhNalbeG+z1uquQfPAPaYUJAgg9M9vS991FlTWk4Swc71MojSkp33TOT7oFKcresWsAtR1J/jHGBPr6kmC/UIyEqdUu2RIol8yeoBwdqIDVr90Ce8+7xe6nyDpWtrZuNoGkmJvW/P/I5I9J6NNEJKPg+oMwlEti7uBLPjZDnex2zqycrWDnPyqHsEFfFqWyIppTt5dB2IsxQB4MV1GZqSNM5lABXl3g0Mta38ZNjZKb2OcaRpVL+wFCPK7TlGZcApJr8/9XHHDmBC/sp4ImxZa36/ncRF7VR+2iuUDE22C5LyoQ1eUyYDvvDSHfnPYiQjINoYqevMNSOat+b/b6bbioxr2DzpJu1uGmM0HLW2+YP4KittFdHP1y+S1aD8d6MWLe6csDPo/BrvkNiW2OWbk8H1OqDVCuWVZA/wVRWcf9nlpcLIqTQA+dUocW9Ax9E4rnCbyURfwIc+STb8apicuLBxUsxer5+M5FgSlNiFNzRzyhCUug+EsJyuLZFCinpwlMna+PJsV0a/IRor7sY+uY/PS49Dwz5brBjvfruxPEm0dd2vHnq6o1OPdjtNg5gOXwU081Yjs0DaXEznC6K/A9Zy8w/6lIE5f8aVLL0syCYuqlzbHEHqlw8NT8Lv5AJdHlEzqbpRTLe1h5OJoDxKMm0yMkv3njWjwsgtTwFuc7BNr4EXFwoBjhQxKjvf23u12y26xWCeJUyBSVLccmVSjociOOkvqVTrYWL/P4CVL1Uj6gVt9ZUxTFZ5h+tnz06T5fik572bTteEdi3MlQx1edA2PgUM5hz2pXfaiRBSsxF5TaSkPIKD/hJNDj/kO2YFUOfWotK5yL8OfHZoJPQvXa+PQAYIGyfFLquJsYR3TiSce3rjuroax
 JPzB+gcM
 V4KAQmMvhCLeelKb3ozVsKpg2rlLTwhn44fbx+57u1+JRKdPL7ZU/XSmuA9Zc+ZXKJy8KBSx2PCFFv7Cl0Ha/tlBy4cStwuxl2loYzW8wG3KmQybL8HTrFD+/WxF7PyEenS1AWpgigFnJUU15OAO76luqwXztpR/jcyyoA3qSBzzPmECCPgj0csRNjxzV1lbLmJHxR49FY+ViJDU5TgqbVxf7ZclPjP8tq0hcd7aZ7isrgyVPtPadfGZhBokhzIDLaFrAG+oZ4/PxVYoK9T6NMS8bpUDKsQWLnhzg+jh7zd8irkE5K3Vw4Wy5zKtBaeRv8W+4j/ZXLDL3J03LBh9FCg5wpPz+uzKnVjUKEIvtJvukaTdvC9edOPr8F4dY2hUIJ8BhNHoh9RhHBzX0NDTDWVsRE7Ia7mwBVnm+8X1sVhYjiq0nKsNklO67IVaRa/9rmXcSbXQ9kWu3qsEBcho/4O/nrhVRUwH0btrzBONjXqPQ7NhpIPJnHEvO1gv2QdcK8RGAqHpSXcHAAmfJUG7b3gActg6EhhCNs+cEZIsp04xu7nM0ZcTPzaJ1DF3rYeZYC1Lg+z3ssjMA1w/BOQ4RNOrTHWpHVq6eIE5gosy0zUTGZuqGKh/D7Zx7bA8+fADQ+TZGirbD9U1WIo0N1tY02DyQMptSpZrJb0nO91wmxXiLF2tUvaxjXvLP8ikWJRH2EboZFohTOI9RnMdFLBwdQKuO5bT3rfwjZnDUPjF27f0aOc2ORSjhg/Yj7g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/liveupdate: main() fails instead of skipping without
  LUO or sysfs
--

commit 2e6e1ce3039c2492b97f22ad23aa5484523f9db5
Author: Chris Down <chris@chrisdown.name>

selftests/liveupdate: catch incorrect file accounting across kexec

This commit adds the luo_handover_stats kexec selftest to verify incoming
session and file accounting via sysfs, and mounts sysfs in the vmtest
initrd.

> diff --git a/tools/testing/selftests/liveupdate/luo_handover_stats.c b/to=
ols/testing/selftests/liveupdate/luo_handover_stats.c
> new file mode 100644
> index 0000000000000..c465a938ec998
> --- /dev/null
> +++ b/tools/testing/selftests/liveupdate/luo_handover_stats.c

[ ... ]

> +static void read_luo(const char *name, char *buf, size_t len)
> +{
> +	char path[128];
> +	ssize_t n;
> +	int fd;
> +
> +	snprintf(path, sizeof(path), LUO_DIR "%s", name);
> +	fd =3D open(path, O_RDONLY);
> +	if (fd < 0)
> +		fail_exit("open %s", path);

[ ... ]

> +int main(int argc, char *argv[])
> +{
> +	read_luo("incoming/state", state_before_open, sizeof(state_before_open)=
);
> +
> +	return luo_test(argc, argv, STATE_SESSION_NAME,
> +			run_stage_1, run_stage_2);
> +}

[Severity: Low]
Does read_luo() cause this test to fail instead of skip when Live Update is
disabled?

When Live Update is disabled, luo_sysfs_init() returns early without creati=
ng
/sys/kernel/liveupdate, so open() fails and read_luo() calls fail_exit()
before luo_test() gets a chance to call ksft_exit_skip() on /dev/liveupdate.

Checking that /dev/liveupdate and /sys/kernel exist via access() (without
opening /dev/liveupdate and triggering deserialization) and calling
ksft_exit_skip() when absent would match the other liveupdate selftests.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797802756.gi=
t.chris@chrisdown.name?part=3D4

