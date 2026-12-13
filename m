Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 76F4E606A330
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 18:44:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ntcaXun2
Received: by kanga.kvack.org (Postfix)
	id 52A4B6B00EF; Sun, 13 Dec 2026 13:44:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 503206B05B3; Sun, 13 Dec 2026 13:44:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 419226B05B4; Sun, 13 Dec 2026 13:44:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 260C86B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 13:44:13 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A78441C444E
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 18:44:12 +0000 (UTC)
X-FDA: 85539834744.22.8E8F594
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id 0B81E4000B
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 18:44:10 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ntcaXun2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashal@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashal@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797187451;
	b=s3dDmepzC+we0qYMunC5UFgWkrN3Ei9Ru9Cu6374PR0u2oDekS2ZXpVxJkGyz8E2C9zJEQ
	IPRAOzJQKtQK8NSoHccFwcb7lO+YtS1upkbKlQiHy+X/J1zLtLuh515dxwjsswKNHkGzU9
	tKBIcxfsOqYdfXafFWiFnp3dtQ89cOc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797187451;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=NIVesMOF+JUhaMdN5JF4LIl3apFidh8Mzsn02bPnQ/o=;
	b=LreRbd3lz1cbEaoKKA1p68Rxr/BEoEFMpvel052MnvhOhl4eXb64n1soGPouXRGARiywqL
	juQahJ849KiSU0x+b1NGrA4O/4fJ9pYJqvwi656TKV1LrJgZCXdf3SMydBbId4kyRkd3O6
	JqFWgrDwPBAV1OdMPwcUps5xEcGCIoA=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ntcaXun2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashal@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashal@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 38AD0443CE;
	Sun, 13 Dec 2026 18:44:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00EE51F00936;
	Sun, 13 Dec 2026 18:44:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797187450;
	bh=NIVesMOF+JUhaMdN5JF4LIl3apFidh8Mzsn02bPnQ/o=;
	h=From:To:Cc:Subject:Date;
	b=ntcaXun23nO98DoEgXL1yI27O5Hog7esmaW3IqAoKXI9ATNM7Jojc5uhZazprVW99
	 0CEv78prGzGmR7JuCeIgBkp4fe/u5VrwAgJmIoivk4C5y5xYz8mapdlN6dJeJ2UkUt
	 79DrrDRvQZE66j3+PCxi1TS6ojbo6qrawRYVJXOdjj5jMCL2Y0Frp9cGALL92A5hiT
	 WoR3w/V2ewllhB+TFSyox5PCRdn958cq7qZdKiVfFIfv9uMZ1hijviQnoumDI582O4
	 +tPGkc5+8aX9IiPB+zQ9XnD7Ek/x6+ufwnWQotJgqqgEAPrFrxjB0izcCpxx9RgmPn
	 IE1eY+iGj7CLQ==
From: Sasha Levin <sashal@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	Abhishek Bapat <abhishekbapat@google.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Hao Ge <hao.ge@linux.dev>,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-next@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH linux-next] alloc_tag: let procfs copy the argument of ALLOCINFO_IOC_TOGGLE_TRACE
Date: Sun, 13 Dec 2026 13:44:07 -0500
Message-ID: <20261213184407.1714862-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 4y9171hxaubewgf1yogpxsacp7ke7t1j
X-Rspamd-Queue-Id: 0B81E4000B
X-HE-Tag: 1797187450-626987
X-HE-Meta: U2FsdGVkX1+Gx1w3ERHB9S5UmkJx0EwHJ68hL2iQyGWajmjUvm0SiNQwkUBbKdnP0DFJzHvKKwBUbLlaH9b9HIMT2XW5qH+rIO9B9WDfxsKsWr8jGS4y/a4zorsKOn0kIE8WCzyjDDgBCyPsxaGhclqdlGCRQeFtQa5Bqt/kVJqj6hEb670rhPEb7tuAZWEbuOXhDVvctW+xPfcxuEUg1b1szGg/MjjA44lvheilJYpE1OldGov+IGdg9+R4ipw6OVGaDeep4NEw7FJE9gTXwNVtI6ma5lAUBsYGfqoGiFCNnKBW9u71QVLxhwinZNQVPLlHk4iuqV26+zFqX7JEWUpf8SoGr/UhPfOl9qOFGhAeLZesQXV9ea79ieGsZqfilf6eJEbxz2Cl+GH0qpZB56EfZftMXpSvzI60rHhD7ZwZDylAf/N9FnVFRP4fV6VwdJ4hiJu8ug4XTTOWBIp91OFGzvsKlRny5Qwi9XorOukcSdsk92pV+88n1uSJxL/Akpy278NFYjFh1blteLj0vXunN7BdqYD4W0V0BYlqB+yZNE//hFZ19FLhrxoBdH5+81GmGVF89ymeS50pJTf6xnY8+rJRP+2JUtv0takkf5pGmZNTb2GzEWFt9N6XcKQPasVXmOC2ZFIgH67bxgAHdYLh6uRrDpFAqo8TFUxgf/InhpM5VjVLVNY4VsfTWTiIYdgCxMJnyReRF9wa6l5o66tNtCJQ98wh9MtpgPUFDSNNeCCmyw3+r2F9zeM8v3K43zcWnwTBM2JkPTOo2yJFLjnIVRVhpB/bhWdNcJE3eeQETomZ1+L/hxSnUgRQjCrW2pXxZixxjuFfD51DoF/4mB04qD9knleAK9+MJVeOZxrka9qs5GUOi6F+rwncZgcd2LeB+owH7LZzneuUUlDs8WgP/8xXat+rHeTqecCdKSAY/D8mVznK51O63rntDXO6ovTZSH94oXSiE+YnquD
 IZbRTblb
 57WHLKbH5pVYvWfjVnLa8HX2723xCxkUcHOAg8Zom9eKj9dyaP31tjOHznMJ0/X/vZDo91xYGORf+or40sX3lQri0malu8/hrHzYjaG/p5c13zCyjqicXv8R3Nej1PNDl3ZjaY71q2DAOCO4edxkSvU6TJ94vJyc+1+GSDczE82NLWiRQ4gqB1WIx9/L2fiIJb2ORGcfjc0ZPYyYy2A+MvBGK2CS0WjW24qFCuJlwvxG+ukMFzRFazlq4yjcfqE/o1waZG02njdfUx8QICei12qALEQy8Jc72QVEDEVCeznHDrj40qlHWIxWX6PfXuZphyORWu90raWEefnXZ/YStr9mJE001nw2i5hIHGZgsGExzkxTcu8l2tLNp9TlbW7nUnZ3iR3fw4YWApi6U3NajPacfS3KR3kpbv8hFR+kqx896l5Twu8TPvPVhIn97IUYFE3v1A6QYbl3GJuutDBK37MDhJEQutD1P3F/tSV2PH1RPBnodcSkd89hW63rna6IzMurA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit d7c2fa638f96 ("alloc_tag: let procfs copy the ioctl arguments
of /proc/allocinfo") in the vfs tree moved the /proc/allocinfo ioctls
to ->proc_ioctl_buf(): procfs looks the command up in
allocinfo_ioctl_args, copies the argument in and passes the handler a
kernel buffer.

"alloc_tag: introduce IOCTLs to toggle allocation tracepoints" in
mm-unstable adds ALLOCINFO_IOC_TOGGLE_TRACE the old way. mm/alloc_tag.c
merges without a conflict, but the new command is not in the table, so
pde_ioctl_buf() returns -ENOTTY for it, and the handler would call
copy_from_user() on the kernel buffer if it were reached:

  # Failed to toggle tracing
  not ok 2 test_tracing_toggle_and_filter

Add the command to the table and read the argument from the buffer.

Fixes: cbb1481c37ce ("Merge branch 'fs-next' of linux-next")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
On next-20261211. mm/alloc_tag.c merges without a textual conflict, so
nothing flags this, and linux-next has been this way since both sides
went in. Whichever of the two trees is pulled second needs the same
change in that merge.

tools/testing/selftests/alloc_tag on next-20261211 in qemu, before and
after:

  not ok 2 test_tracing_toggle_and_filter
  ok 2 test_tracing_toggle_and_filter

 mm/alloc_tag.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/mm/alloc_tag.c b/mm/alloc_tag.c
index 329dc58f78c72..5067f246174ea 100644
--- a/mm/alloc_tag.c
+++ b/mm/alloc_tag.c
@@ -483,7 +483,7 @@ static void alloc_tag_trace_toggle(struct alloc_tag *tag, bool enable)
  * ALLOCINFO_IOC_GET_AT. Tags already in the requested state are not an error.
  * Requires CAP_SYS_ADMIN.
  */
-static int allocinfo_ioctl_toggle_trace(struct seq_file *m, void __user *arg)
+static int allocinfo_ioctl_toggle_trace(struct seq_file *m, void *arg)
 {
 	struct allocinfo_toggle_traces params;
 	struct codetag_iterator iter;
@@ -496,8 +496,7 @@ static int allocinfo_ioctl_toggle_trace(struct seq_file *m, void __user *arg)
 	if (!capable(CAP_SYS_ADMIN))
 		return -EPERM;
 
-	if (copy_from_user(&params, arg, sizeof(params)))
-		return -EFAULT;
+	memcpy(&params, arg, sizeof(params));
 
 	if (!allocinfo_filter_valid(&params.filter))
 		return -EINVAL;
@@ -559,6 +558,7 @@ static const struct proc_ioctl_arg allocinfo_ioctl_args[] = {
 	PROC_IOCTL_IOC(ALLOCINFO_IOC_CONTENT_ID),
 	PROC_IOCTL_IOC(ALLOCINFO_IOC_GET_AT),
 	PROC_IOCTL_IOC(ALLOCINFO_IOC_GET_NEXT),
+	PROC_IOCTL_IOC(ALLOCINFO_IOC_TOGGLE_TRACE),
 };
 
 static const struct proc_ops allocinfo_proc_ops = {

base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.53.0


