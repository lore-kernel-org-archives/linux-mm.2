Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0F03D606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 00:29:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jPKm5Hos
Received: by kanga.kvack.org (Postfix)
	id D00516B05B4; Wed,  2 Dec 2026 19:29:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CD71B6B05B5; Wed,  2 Dec 2026 19:29:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C143B6B05B6; Wed,  2 Dec 2026 19:29:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A2CCA6B05B4
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:29:26 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 17EEE16052A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 00:29:26 +0000 (UTC)
X-FDA: 85500787932.23.837D7FB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 8038340004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 00:29:24 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jPKm5Hos;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796257764;
	b=lUHoAZKyLzyDEQL3IJzfpeBe96yOrv7XQMJyPSZDJFJ/wFp9J3FwovSos3D+8Fvc92fMv9
	oBq5TRMk8dUmE/2DuTD3JErqdut62nEH1Yi61/A+0/EbB84YjEp11EKPfiGyjSkCrUUsHi
	uaqEqw1rp9SBsBG3vPxDPu+pWZTwRp4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796257764;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=W5L5tQNPiNhBClX6/teNnQch+S+h2y2CrEwnkxibU8s=;
	b=q+pL0iYtLOlTY1AuGfoTSXgdNHo9hXHP+M+oPofsMwDTZgOzQ54ZJszEcE70J0gWDBGAXx
	+3zHMxk9RYv/tYE5A5hGvv4iVCd01ZPmvuVvYVQMTiqKi6jZO/OYyoDR5Z8b62Yb54517c
	6y7p346dCXrqEpS2PENjiq4nLTxvojo=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jPKm5Hos;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A9DFF44497;
	Thu,  3 Dec 2026 00:29:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D82851F000C1;
	Thu,  3 Dec 2026 00:29:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796257763;
	bh=W5L5tQNPiNhBClX6/teNnQch+S+h2y2CrEwnkxibU8s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jPKm5HosW7dQRAbXPXmGkSg+ePwXSHEpooY8rPz4LCvquONNHGqLvqtZR5whaFZFZ
	 Ztq+ZEf1zMbu+BWWMB5ADV1rolzK3fw/mek2oDzt1J7TUvfyM1Hchfuyo4L9CPXJLz
	 KL9+iTaoD65hs1+e9cVmvz3JZBZbZDboNsOKA6G81RBflmt+L9BVOUQjGR8al+U6jK
	 kKvWSRTA4Z4bFTbAlCsnbey/pPbNx3YXbFM6Tuniy5rm8thUSHp54Roffuu3h3Ou0c
	 6+AQ71PPuU/PtDZogVddnGuW4aN+iihs2ZSaT0VLwXYKcxEy3YIgtTeCG1uPTzWZbv
	 0V0p+APmu9NHw==
Message-ID: <sashiko-outbox-246859@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/13] selftests/rseq: Test two race windows of the
 concurrency ID mode switches
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, tglx@kernel.org, peterz@infradead.org
Cc: mingo@redhat.com, juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, paulmck@kernel.org, boqun@kernel.org, shuah@kernel.org, kees@kernel.org, viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, oleg@redhat.com, bestswngs@gmail.com, xmei5@asu.edu, xujiakai24@mails.ucas.ac.cn, linux-mm@kvack.org, kmehltretter@gmail.com
In-Reply-To: <212cdc1e4b36069d1fb0129e8179b5350df329d8.1796169827.git.mathieu.desnoyers@efficios.com>
References: <cover.1796169827.git.mathieu.desnoyers@efficios.com>
 <212cdc1e4b36069d1fb0129e8179b5350df329d8.1796169827.git.mathieu.desnoyers@efficios.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 00:29:21 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 8038340004
X-Rspamd-Server: rspam12
X-Stat-Signature: saiggo4d4exbznfsaaoi9za3phos3kxh
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796257764-715376
X-HE-Meta: U2FsdGVkX1/dxpUjIh/QYp36BxnTUd8C1gmjIC8KochddCSNqVPSmp40go2EmjmUJGB/IrUgTm3XJLr0T3twxe/AUT4MCBM8dYS366VpUnOwClGa5pB/UY5FfIRJ46LOrdIRegQQREDGsSquBb3xUcvS+dhmCc7cuTNuQzWpMadGHZiOD9bJCsoakL3qVH5rYGJJrsmVrS8eE38P/GHWHP4J45YzIThiqLW8NUxIZHIsp+1NWwDJfyFn86Yt02P24iwQRFKz+931oRF/LQL1u4lBOiPzPLxkkTuipiyaLeA6dGVSuOx1w6/pxU5gXkRvQ5QxD28TxglzS/HGkPYo3580M8j3Aw/aGK5Ny/eL3COQ92nibIYhfjo3ZbjJpS/JrN2JbXxlGq/7GrelT9fGWHC5G6RgnDiGGwmyRnrWoPwe7eW5D3B/9Id2TzD6YhrcHyFdJwd0OAOBen8AihM6VUH0PFeh+6qF6Y1PtiAAUMi7kjOZ9o8ttm6zgK1lRPQuWLAX+bRhuCL0KtDoLdGQJiIJUU149LT5XZI/EqbjHc2+dSFRuVoFeM+t1Dnp2i3Cgy/xpZO7gp6GEsT/Tp4UZPZodNqzwb5k9qilvlH1wwTvk/aP9sEmQGtif0lAzXwIOOkyd+rVdICFtZXH9bSZyb76NDT1HLp9+e2i7P8MHWfImPy7dEiW8ykGu6vp5d3l8EpNLeG20dGkqHUNAP1LxOaHHJPU0u9+rINaEJfro1mC+eP0AWmXgqJJRwiubH5ty4fjtnXTG6NEVjfErCjitLU1FRTg/kVdggnNOboh6wSavAJMU6obfVKmlMCf79JJgyiI/3MXfTQFJmOD7/0lgRA5FHW3gruLUF6g/w0pad96JVmACrgvLbFdR91HQUbdw4GWItWehWBC3s9a814mJHXihVGxSciZ39CIkKyBZeGq+2Km2pH62KvGPOUs/f2Mu1Q1yg4bO7Qk4CD4xpr
 5Mp5hmqL
 rlLUK1j+9E1eX6W01l8j9LZrGj3UCQki8Mwlb2yH+TgGTltBFbQ+QhlkLaBn+4TsKBI6sG5t8PidAn/Ok0mZ2jAwE8GnPmqrq6X0pye7cTGPQ5VFTrS40DZiTEqmOyX7kbJZRXrOxrXGFc5v83GZVcU8gS1uRVI1qLdnYHXOyHv2E/WoJ73DnWXh79jgDFKls0qDqDNQiT0Uue3sPsTJUFIpA3XUH1LS80wwntY8mPV3kPr6T8uqircZ+VIVGFLKLp1zLPd47iU5NafPZQXvQu6ATbQO8YdurePpOtKXKrcf8L7k2ULDqKiOyp7WIMywSicEs4htFtYi1t+OFKjxHIhrJoGP0GxMvm8Ajs8Z7CYTnBv5zukclJnC+KiWghmUSICnm+vPgxybzdEkBrVZiOrgO630Fu4bmx2poAC0zeN4xuPmBrdWZQTbw7oDv+YpvJcm6VIULYfWwMfyz16TPLcLHfLe0d6ftnsXkpi5dacdFRMg9F4p4bpTwS55OnMFCJQapCY0+jxnw552cfJfQGuFFSOm2W434uujdIfljsLERIeQwSxXzdDzENDiWdHknxomvSQvmmXiPaSjy810Kg7ydprWjgaWpuyh4JoE5HfOwfR5ibvroY7GkquSdU2ZGoTnez/sC7U99ElBAH7vwlsalyhNYs25VQ5CgOP8SRvCg0CYGV1CfN5S7bmpdQOmoQEt74Wcn1pp4LhT5jsLyp3c1vriJ8IyLEwBI6UpaFSCxfPp1eDtrUlVfAFPTWPMWNiVTklxUsuZOppDRhuNByRBHkF9KiIa16Nir5G0yrYb7ngwzVk5xTGtOau6od0yV4LWNZPvO9s74hCH3UMkpQb0X3BSzGDUxyhlz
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
- [Low] selftests/rseq: insecure /tmp file creation in
  make_loop_script()
--

commit 96307736da2af3de9716a28136bee61c98351a48
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

selftests/rseq: Test two race windows of the concurrency ID mode switches

This commit adds mm_cid_window_test to exercise two race windows during
mm_cid per-task to per-CPU mode transitions.

> diff --git a/tools/testing/selftests/rseq/mm_cid_window_test.c b/tools/te=
sting/selftests/rseq/mm_cid_window_test.c
> new file mode 100644
> index 0000000000000..32527fd3015f6
> --- /dev/null
> +++ b/tools/testing/selftests/rseq/mm_cid_window_test.c
[ ... ]
> +static int make_loop_script(void)
> +{
> +	char *const av[] =3D { exec_path, NULL };
> +	FILE *f;
> +
> +	snprintf(exec_path, sizeof(exec_path), "/tmp/mm_cid_window_test.%d", ge=
tpid());
> +	f =3D fopen(exec_path, "w");
> +	if (!f)
> +		return -1;
> +	fprintf(f, "#!%s\n", exec_path);
> +	if (fclose(f) || chmod(exec_path, 0755))
> +		goto unlink;
> +	if (execve(exec_path, av, NULL) =3D=3D -1 && errno =3D=3D ELOOP)
> +		return 0;
> +unlink:
> +	remove_file(exec_path);
> +	return -1;
> +}

[Severity: Low]
Should make_loop_script() use mkstemp() with fchmod(), and try the test
directory before /tmp as mm_cid_execve_test does?

Opening a predictable PID-based filename in /tmp with fopen(..., "w") and
chmod() is vulnerable to pre-created files or TOCTOU replacement on
multi-user systems before run_child_join() calls execve(exec_path, ...).
Hardcoding /tmp also skips Case 1 when /tmp is mounted noexec.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796169827.gi=
t.mathieu.desnoyers@efficios.com?part=3D10

