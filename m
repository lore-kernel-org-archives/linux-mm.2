Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2025B606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 22:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=NkkqQi27
Received: by kanga.kvack.org (Postfix)
	id 1B9E76B05B2; Tue, 22 Dec 2026 17:12:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1910F6B05B3; Tue, 22 Dec 2026 17:12:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0CDCD6B05B4; Tue, 22 Dec 2026 17:12:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D19996B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 17:12:07 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 3AEF3804B1
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:12:07 +0000 (UTC)
X-FDA: 85573017894.01.84D91B9
Received: from sender5-of-o50.zoho.com (sender5-of-o50.zoho.com [165.173.182.50])
	by imf10.hostedemail.com (Postfix) with ESMTP id 689DDC000B
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:12:05 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=bmak.me header.s=zmail header.b=NkkqQi27;
	spf=pass (imf10.hostedemail.com: domain of brian@bmak.me designates 165.173.182.50 as permitted sender) smtp.mailfrom=brian@bmak.me;
	dmarc=pass (policy=reject) header.from=bmak.me;
	arc=pass ("zohomail.com:s=zohoarc:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797977525;
	b=S994Sh4yxEQEktfmdTAO0qDaGgVtCBAbbWNJJlK8O/NO/gHMdHOglUQ5KMlJCWNh6xWPb5
	If2elZk2hwBFTguBkbJ2X3eLpJS+LWgm28nxCIGq32FS+sY54bGFn+jU8gXP5a/7F07TwD
	uan9uVvypWHi/fH5p/dWrEikGMq+poA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797977525;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=lGzSI7V2pgUtO1XQTUxLHdGEevyaDCZ/mXuxKHKesqc=;
	b=LpESH6Zd50vf8Q22z102J/unDASup/sMQ8sQLqrIw83irj/ks/Z8/d8pP6L/fF8N8P3HTn
	E0RWNIeSbewbsVFrizPXtlfbsnliJF15/7hs7kmxZqP7MC28MfrOFCBcRcl3803kswXqpG
	uqhRJ6U/pqkYg+MAsRn+eEjPgpr0VtE=
ARC-Authentication-Results: i=2;
	imf10.hostedemail.com;
	dkim=pass header.d=bmak.me header.s=zmail header.b=NkkqQi27;
	spf=pass (imf10.hostedemail.com: domain of brian@bmak.me designates 165.173.182.50 as permitted sender) smtp.mailfrom=brian@bmak.me;
	dmarc=pass (policy=reject) header.from=bmak.me;
	arc=pass ("zohomail.com:s=zohoarc:i=1")
ARC-Seal: i=1; a=rsa-sha256; t=1797977486; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=PvH9Sqlrc7EuVMCm1VnN51Q8jASJF/jBwsawVWOAfHZuG9H6cO3ZanAgjBcoX5WQteHxakuGlhq8vWQyrqYWtaVKIzdTfA8/0MH2kJVACM0N1weelh68ylLigs5Q+2V5QKEukzFQcrgG5csHIryH3kROeVEC8+YvKa1LtuUiqFk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797977486; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=lGzSI7V2pgUtO1XQTUxLHdGEevyaDCZ/mXuxKHKesqc=; 
	b=M06q5AmBgm6ZOZWS9V+IZjC/gDHX+VGazNhR4tTYR3Grv9RfIRZTvFvCzChk/U336NJQIw+K6zuJOCo+Co0S6NH+hrN6Du/4el8+3UgRYqHU1QpH41qHzUzdItE6BP2lXfq5kuUUn60Z7Xp2YHqXdMcfKWMPHax+l+MerEymsMg=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=NkkqQi27MPN7LOfSpnyk/cFT12P4ZSvd1bQeJFrUiY4FrwE50NGxClEdf0/hYE8Yr6lEzXSgfioo3cwCC3T8rgfDlJcrCjdY+kxSxT4+B2q21oAONmo7wB84iXRmB3D93qcxNwZrVVI+eKEmxOGMb9mSq470z61+Cf7pAlb3NWg=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=lGzSI7V2pgUtO1XQTUxLHdGEevyaDCZ/mXuxKHKesqc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797977485044579.1093844996008;
	Tue, 22 Dec 2026 14:11:25 -0800 (PST)
From: Brian Mak <brian@bmak.me>
To: Kees Cook <kees@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
	Max Filippov <jcmvbkbc@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Brian Mak <brian@bmak.me>,
	stable@vger.kernel.org
Subject: [PATCH] binfmt_elf_fdpic: Size the stack from the filled auxv
Date: Tue, 22 Dec 2026 14:10:42 -0800
Message-ID: <20261222221042.660336-1-brian@bmak.me>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External
X-Stat-Signature: aegx1fidfzx1ag4sijdy3w73hwmysmtu
X-Rspam-User:
X-Rspamd-Queue-Id: 689DDC000B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797977525-395715
X-HE-Meta: U2FsdGVkX1+IkSQMB+Ev2pmLMPl/LJiJO/Od9aN0sdZBDqWyIhRkTVHPJ4xncVRijFBTGLlNi9rtuABkb+B/kXVrec9M4mJ2vOSDAHO6Wtlp/c8zQmkvQ0UpLGoYL22fjyyHOOsC/BF4wIvK4H5lH0S7K++11ZrXgaB1dmKYZIlfol2fMfwgEB+Ia3Y1p/ZWm+qi+cyf395EpbjoTQmMgN5UE+FfD8my4Vb5kScB0fB7YeNZoErnGwuMQfpNQKv42jzlvHWg1QALJk/QVrFgFPGWu/5ky3cLtEWNocteW2GLzfwTeyNRgMnowSh1TwuKa0qHIMWDA6Xs/FZsaZunVi0tkSC5CtPMmesCTx1vjqKIbFte3Ou5eosvPo44jCdXO0Vf6S7p5/q2tyXHLMb1SaAQFcylTQM5EIxFMxdZ6QUZkmqPwMLCRmQ7eUq7hPvaBMn9Ql+yeMmNXtCyY322CfNXo83bAw2SlAHzoIf67xdbIRI5sUj+iFiRS+NRqpnpxMfoGz45s7oAIdoeV3n6vWIeqxDfg3fXC7kK4hX+A8UUllFsJCVblMa1UoDL4JFI4MCQ67rujun9/DJDgswhSBycxuYJYrqwmKmM6nhKOakweoIW5JzBy8sKMX3xVEq7NzxQGxm9jVy05h15vmWCwQy8KQyIyJZr4ApLlHH0I3L9Kd/bSZBUqSj1Hai45sUPt/5tlz/aTszw5LjYw0sKnZLfsUkz6FJksvf5gaw4HkfQGmYEezq9KXoomattUIkr+fOrWqtwXJkAia3th/Ip+zMF/IzN1hq9uazA/WoAfwSiY/ls0Cf/8OC7XawEMZ2uaVk2B7OEUqQBTL6QA8kNiSL8p40ZR+Z60wQDJfDEyhIj0vfZSSRGLmmbLR1oP6jO4hq5kr/KIfezE2OVn5GX3nI5PNyO67PWeeM7/0y++knGhrcnYXU96rC1WghAUOF9DnQynqe7aI3bieT3+q9
 NBvLRBew
 2zqvTiJ0ZFF48x1NUPr4zjmyFRkcjGkSAIbL0PZU+QPChtaWRsvpz2KxHMqGGTls+vOFbDxU12ivATWHwaXeIk39Zmwqa7VMAiywXbxpGHqtT5B85ObEBr73dnY1mZcc5eKOz3uG3t4tj/Itsw+8CAwz7pZ5XWBEUl24gRFM7a55pdzcQ7SPECAjKfNfzzsCJJPuOpU0Dh0U8aBI8Y/lzOyFY8BGVkz7SqFM2+7P7qii92ywe3nzi32Gkg+N4IKZz03Xklzds/iMTCB+Up8GidH9tJAbkYjRFfWBnrZPNXzOrsfEb9/tAyYl2YFK7B49vJ/fbv4UKfga0T+rlPkug0QOTpx09aIEsCPsjDPbgPQrNYkE4InHkaKHSPyfvg1ki+RwiShjutxtGj/eRRY3znRJN5C4pPm3/bauoOXW/3R6TMubUI0xARxbKFcx6bgPTC2m/GdnJhTiNgrCQ+MsJQVS3+TGQlUelWrnn1zZ5d7U3rk3Z+djTO1B1r2TEO6QG25xftUtTE8+GifKres7cpkBYaeFwiWcxzJWI1/WaFJRmkT21UyUdmSQs0pPL5qK6hk7260E60N1jvpoUOSrzyRsSh7twjX5gqTabK7hvEFgy5kmy488v8FIZG2GqT0Ea4QX9R3JqSFtSxI8J34+VhUvkteZv/fKFH6q9nIc2Mfdfp6VsL/jGf41DXW1zODrw0TrJartjFRo8r+h283J7QrTSLQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 32-bit ARM with an MMU, CONFIG_VDSO=y, and CONFIG_BINFMT_ELF_FDPIC=y,
executing any FDPIC program hits BUG_ON(csp != sp) in
create_elf_fdpic_tables(). Any user who can run a program can trigger it.

The stack is sized from a count of the auxv entries that is made before
they are written. The count includes AT_VECTOR_SIZE_ARCH for ARCH_DLINFO,
but ARM doesn't define it, so AT_SYSINFO_EHDR isn't counted.

Commit c6a09e342f8e ("binfmt_elf_fdpic: fix AUXV size calculation when
ELF_HWCAP2 is defined") fixed a similar bug for another uncounted entry.
Instead of fixing the count again, fill saved_auxv first and take the
size from it. The layout of the stack doesn't change where the count was
right.

The entry has been missing from the count since commit 382e67aec6a7 ("ARM:
enable elf_fdpic on systems with an MMU"). At first, AT_SYSINFO_EHDR only
overwrote AT_HWCAP. It became a crash when the loader started to copy
saved_auxv.

Fixes: 10e29251be0e ("binfmt_elf_fdpic: fix /proc/<pid>/auxv")
Cc: stable@vger.kernel.org
Signed-off-by: Brian Mak <brian@bmak.me>
---
 fs/binfmt_elf_fdpic.c | 40 ++++++++++++----------------------------
 1 file changed, 12 insertions(+), 28 deletions(-)

diff --git a/fs/binfmt_elf_fdpic.c b/fs/binfmt_elf_fdpic.c
index d3872169f55e..3254ec4f1977 100644
--- a/fs/binfmt_elf_fdpic.c
+++ b/fs/binfmt_elf_fdpic.c
@@ -507,7 +507,7 @@ static int create_elf_fdpic_tables(struct linux_binprm *bprm,
 				   struct elf_fdpic_params *interp_params)
 {
 	const struct cred *cred = current_cred();
-	unsigned long sp, csp, nitems;
+	unsigned long sp, csp;
 	elf_caddr_t __user *argv, *envp;
 	size_t platform_len = 0, len;
 	char *k_platform, *k_base_platform;
@@ -591,33 +591,6 @@ static int create_elf_fdpic_tables(struct linux_binprm *bprm,
 		current->mm->context.interp_fdpic_loadmap = (unsigned long) sp;
 	}
 
-	/* force 16 byte _final_ alignment here for generality */
-#define DLINFO_ITEMS 15
-
-	nitems = 1 + DLINFO_ITEMS + (k_platform ? 1 : 0) +
-		(k_base_platform ? 1 : 0) + AT_VECTOR_SIZE_ARCH;
-
-	if (bprm->have_execfd)
-		nitems++;
-#ifdef ELF_HWCAP2
-	nitems++;
-#endif
-#ifdef ELF_HWCAP3
-	nitems++;
-#endif
-#ifdef ELF_HWCAP4
-	nitems++;
-#endif
-
-	csp = sp;
-	sp -= nitems * 2 * sizeof(unsigned long);
-	sp -= (bprm->envc + 1) * sizeof(char *);	/* envv[] */
-	sp -= (bprm->argc + 1) * sizeof(char *);	/* argv[] */
-	sp -= 1 * sizeof(unsigned long);		/* argc */
-
-	csp -= sp & 15UL;
-	sp -= sp & 15UL;
-
 	/* Create the ELF interpreter info */
 	elf_info = (elf_addr_t *)mm->saved_auxv;
 	/* update AT_VECTOR_SIZE_BASE if the number of NEW_AUX_ENT() changes */
@@ -677,6 +650,17 @@ static int create_elf_fdpic_tables(struct linux_binprm *bprm,
 	elf_info += 2;
 
 	ei_index = elf_info - (elf_addr_t *)mm->saved_auxv;
+
+	csp = sp;
+	sp -= ei_index * sizeof(elf_addr_t);
+	sp -= (bprm->envc + 1) * sizeof(char *);	/* envv[] */
+	sp -= (bprm->argc + 1) * sizeof(char *);	/* argv[] */
+	sp -= 1 * sizeof(unsigned long);		/* argc */
+
+	/* force 16 byte _final_ alignment here for generality */
+	csp -= sp & 15UL;
+	sp -= sp & 15UL;
+
 	csp -= ei_index * sizeof(elf_addr_t);
 
 	/* Put the elf_info on the stack in the right place.  */

base-commit: 36a892d0dc65d9e8720dba821643dd267079a54e
-- 
2.56.1


