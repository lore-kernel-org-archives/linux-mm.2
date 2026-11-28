Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 14044606A323
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 20:15:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cR7KHy1T
Received: by kanga.kvack.org (Postfix)
	id 1A7756B05B0; Sat, 28 Nov 2026 15:15:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1587E6B05B1; Sat, 28 Nov 2026 15:15:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 06EAD6B05B2; Sat, 28 Nov 2026 15:15:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D554A6B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 15:15:06 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id CEDD2160734
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 20:15:05 +0000 (UTC)
X-FDA: 85485631770.21.5B47879
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 292CD40004
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 20:15:04 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cR7KHy1T;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795896904;
	b=y4T3R1bl3uxvxvLMehR1a1IV5ijLhCQOADgFLzLENNcURBfoitWKV5ELWuRBqg/JlUFwGz
	ov/gBz616RMut4Ar1zK9RuQ0nDekeLqdGAzPw9UDLPQPD3GiGxilM5aKUW7tXqNs4FdKht
	UzK7JU1qI6z+cO+y9camipzC0C7dZOc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795896904;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=g7yJpjCy3WDhJ5YKAwJKHQW4C/kO0sMzoLwtx9Lfsgc=;
	b=OMUg3j6u6CJiITwe/5TkK5xkahlvwguZQHzryNlfvO+W6umZUyFK9eC28cPFW0FdxPUh0V
	gdQ68l5CblsZfL71EX24KlQ/rUvul9zqdotQUg3ZWpWFnyWzDecOILwJR6DvF+mZ3hrHTR
	dMGMcKDvexT4lEYHOERCYmcNWuB7BUw=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cR7KHy1T;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0073240E90;
	Sat, 28 Nov 2026 20:15:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC9281F000C1;
	Sat, 28 Nov 2026 20:15:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795896902;
	bh=g7yJpjCy3WDhJ5YKAwJKHQW4C/kO0sMzoLwtx9Lfsgc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cR7KHy1Tq2S8NT3lZu5RMDOHHkkWPy5WatBH6zgfx74eNCKbenscyQhhjegCJ/1oR
	 B7uT2DCfjfkWAM/l44gZnQu0s1GXPe+wpZASoaDK4AdCoTekDBtBUz2/p0CFEasJ9e
	 R+fuRwFWxqocPyEcyhigjfnccH9eZ3IvXi3nQRayXml7VVot2aQiRupCiuS5RNRjpP
	 eaUgGWFM5Ex+bImw25khvzU4N64Z8N9bhiGPPEuShACkFa6zvAZcoD5YrPNPPuaPGC
	 BTYo7TtQ8EZgDXVtXSNcA0iO5jN91RGyvMLBDLmjQabXzGcY3Pfl5I7VNxubaDlQoQ
	 rpHrw4uwW2SJA==
Message-ID: <sashiko-outbox-239006@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 01/10] objtool: Make validate_call() recognize
 indirect calls to pv_ops[]
Reply-To: sashiko-reviews@lists.linux.dev
To: "Valentin Schneider" <vschneid@redhat.com>, linux-mm@kvack.org, x86@kernel.org
Cc: "Josh Poimboeuf" <jpoimboe@kernel.org>, "Thomas Gleixner" <tglx@linutronix.de>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>, "H.
 Peter Anvin" <hpa@zytor.com>, "Andy Lutomirski" <luto@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>, "Arnaldo Carvalho de Melo" <acme@kernel.org>, "Paolo
 Bonzini" <pbonzini@redhat.com>, "Arnd Bergmann" <arnd@arndb.de>, "Frederic
 Weisbecker" <frederic@kernel.org>, "Paul E. McKenney" <paulmck@kernel.org>, "Jason
 Baron" <jbaron@akamai.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Ard
 Biesheuvel" <ardb@kernel.org>, "Sami Tolvanen" <samitolvanen@google.com>, "David
 S. Miller" <davem@davemloft.net>, "Neeraj Upadhyay" <neeraj.upadhyay@kernel.org>, "Joel
 Fernandes" <joelagnelf@nvidia.com>, "Josh Triplett" <josh@joshtriplett.org>, "Boqun
 Feng" <boqun.feng@gmail.com>, "Uladzislau Rezki" <urezki@gmail.com>, "Mathieu
 Desnoyers" <mathieu.desnoyers@efficios.com>, "Mel Gorman" <mgorman@suse.de>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Masahiro Yamada" <masahiroy@kernel.org>, "Han
 Shen" <shenhan@google.com>, "Rik van Riel" <riel@surriel.com>, "Jann Horn" <jannh@google.com>, "Dan
 Carpenter" <dan.carpenter@linaro.org>, "Oleg Nesterov" <oleg@redhat.com>, "Juri
 Lelli" <juri.lelli@redhat.com>, "Clark Williams" <williams@redhat.com>, "Tomas
 Glozar" <tglozar@redhat.com>, "Yair Podemsky" <ypodemsk@redhat.com>, "Marcelo
 Tosatti" <mtosatti@redhat.com>, "Daniel Wagner" <dwagner@suse.de>, "Petr
 Tesarik" <ptesarik@suse.com>, "Shrikanth Hegde" <sshegde@linux.ibm.com>, "Dan
 Beimborn" <Dan.Beimborn@qube-rt.com>, "Pak Hung Vincent Chiu" <pak-hung.chiu@qube-rt.com>
In-Reply-To: <20261127201221.434876-2-vschneid@redhat.com>
References: <20261127201221.434876-1-vschneid@redhat.com>
 <20261127201221.434876-2-vschneid@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 20:15:00 +0000
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 292CD40004
X-Stat-Signature: wenze7w8hrk9dk497bepez5n8n45i6nu
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795896904-842417
X-HE-Meta: U2FsdGVkX1//n0v6c3MUR8Abr3NxA0bl2CKlpvItkPBAjtgoibF5hxmpXCo+1O2LYQJQBwjgWoNTQiWSowExeX09Aw4+ydv6kJuWY2XLhnlfWj18F6MwsW2JzoN0NGC2Q4pNfu463NIejBfqYMkj0Kvu0CaDyRl+PhmqJ60U8Cr9y9bXrTwX3hy2l1UscsH6iQWcTzZcYQolrum7d2zcVjVXuLgARpj4oqY1LMBwNnFEqw5G5UC8c8MgEmnUWdQvdWvb9SlhfqbLU2lRYgbCAMCt7a1YcwA70nHbwsQ79xWTSCrNbRZPtbVwuDRuqdLcyR4yLnI9rrRK8L+A5d45v81wWueerGxQFnwIBYesjGqc54kii4vlVC02aflu7+Nc7jRzabOZur6lqAKaXqTmUeBBSJsS2dRq9fzs5l8ASlgTj2OOC/lCrgDFHF462Pe52xmzT60WdVdMhfEH7EwDgkeNqiMxENtk0H6XU4iBULHzfp0MfM0bHlVe2UEZgE3YlElLe685CElpjgZkzhty8rXI8gQrSRoK4fOV4+Cg2kVIlDUehJYr5oIAsUiM+6vX7pRGOMLQfIvjgsMH9mo144/x97YZ6o1s1yw4FCsY8vhk/4BsZD+h8VvYT/DDWRRho/NWcYFWEfBSRQCOqsMhtviPvX+vv4ZsF08mA69FZdb9Fz2eyfevYEiom4E/l7J8+gsbRhk7sqcPAucUK4pqD44iF6HpvUtKtAf2E+yPbBegqd0huo0ippPatzMWZBrQ3oy0K14BDvEovVdrVICHuYqpq+p+oFEBMOdwHkiEMPJInB7R5BaB2dgQ7P9toUdZ1z76tAdwVYUw6AV8L9qy2ouFDK+3LaaFAM6lnr0rLZX4itZnA/k+HPiWoDq871RDey9eNmyKc/LFjm9jrZ+Aem8+ILiLIC3PXGH2kGxuAz+tVLbqU9GL43gY1EhkQwH0FRj9RrOAvxz8+8WZb3M
 jm9UCp94
 AgJfYpXQumsU89TlP/ncPXKc1Fws4HBT3F/SM/fP8W+iPK7nu7SmZeRKLnxx2nsiRumVwJSZ9pIUATdm5Y5vQpBiRNRlQnKeBSvo+UxZJv1ur6gXDtiVffYuvLfaPpQqS9JghJEtxbikhREwdeSIX2sf87+r4xvL2uLbMboehaIxMiYF9ZE6rxfiendlZEdQGGfojL2f3sAmysPKBke+95G+k+lxYU5L2um16A7PTIVXtm6KnnF4vw+AUEepsgk+uL6W2ED7/MiYKGvhPx2/raEx1qCoeNBLjYs4w5z7Oj5dDIAqZyPVWOPDht38EB5HtXvq0G88vleekYbcSp9a620nF1GMORHvl7K+d+FsZTUQbvj17trj+/OPKydlmxcYlSmZY90AENwjG+GJ16YG+fq8eKRMOxNEdeFV/3XeRCsK8ujEXiWpsp10+cESyyd+6GxjyTHu/36bP06CUskEO3fG6jqFeJb2ukby2ZtJ5zOY83jRPePCWl9An+OokAr7IJ42M8OprnX/OhNwGI5QKNFhzB3fEDsJjfCrcbakJ05gmm53dOsmC7Q2/j9glY1RGMblgoBfc2iHGfJATanahYccXSkBAOzIGIWYvHAOi5gAJ0GWKrYoFdVZCmF7VCclNHcZPPdxHG2yF9OAkeCYpuRe3vDDeqCoVGdl+GaADp1QC2e8miZ1TgWzHOtGb+HShCNCYh1Ig4UWy5mUJoaFclb0Pf+2FxGLMBmrPuOmpH7+GL9/lYmUcbOByaVinMz6BRssN7HySdNvOkS2DZY2roJWzsT+q9DXVsmYY5eW6cD92LjhrSd+UPGKK0kMtn5wpz/Z+dgVZOQaSTj0ymsX02YP8dON0HbIH1kWevY043K0gKWvfyGd1iU0MJ3KTNGHEqvwBtwODHsRsoLICAQzd5jUCtdbc+OWQmmoLxhOirmBMUh5F77B2FkuWvw==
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
- [Low] objtool: stale arch_dest_reloc_offset() reference and missing
  Fixes in commit log
--

commit da1902185020d224da0bb5054ffc562cddfe29e6
Author: Valentin Schneider <vschneid@redhat.com>

objtool: Make validate_call() recognize indirect calls to pv_ops[]

This commit passes the objtool_file pointer from validate_call() to
call_dest_name() and adjusts the relocation addend when computing the
pv_ops[] index.

[Severity: Low]
In tools/objtool/check.c, call_dest_name() calls
arch_insn_adjusted_addend(insn, reloc), whereas the second paragraph of the
commit message states that it uses arch_dest_reloc_offset(), which was
replaced in 41d24d785897 ("objtool: Fix x86 addend calculation").

Also, since this commit fixes call_dest_name() passing NULL to insn_reloc()
and using an unadjusted relocation addend, should it carry Fixes tags for
db2b0c5d7b6f ("objtool: Support pv_opsindirect calls for noinstr") and
0932dbe1f568 ("objtool: Remove instruction::reloc")?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261127201221.4348=
76-1-vschneid@redhat.com?part=3D1

