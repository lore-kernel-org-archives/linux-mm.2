Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2F0D5606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 11:45:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ovTuf6hm
Received: by kanga.kvack.org (Postfix)
	id 2B1966B05BD; Sat,  2 Jan 2027 06:45:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C77D6B05BE; Sat,  2 Jan 2027 06:45:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0DD466B05C0; Sat,  2 Jan 2027 06:45:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 825206B05BD
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 06:45:32 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 0122B1A058B
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 11:45:31 +0000 (UTC)
X-FDA: 85611355704.28.61EA690
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id E6BFC180002
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 11:45:29 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ovTuf6hm;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of devnull+topalemirfaruk1.gmail.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+topalemirfaruk1.gmail.com@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798890330;
	b=0esEdPNasNqB7Eyx6NEYLVUKwM/12DqY+sJrkH+L4H3AwdA1VJ7Nr6Lp/fg4PVlJmD9UeO
	fUZyPTntfe8nYe0fl+m+AxoRUIqzQ03q8CO+2LVN/4HocIctodG8fOjfklbu+WBWmFNarr
	Dgf0WnDWllyllDT3hI87lfU7NIFXalI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798890330;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eyYfmW4em7WqSqNuYb653wdHZYE4JpuQDlu1L1+ZUa4=;
	b=h/2sq2d45RPpKNeLy3twaIeCTH7p/UhxayP8YatBw+rywFbVaBQb6a6ScgPEFwv4g7o3Mq
	CZ+/qfDSeh5rwWDYeFGREoVFV11Feb0aP/Y5jXKVCO+OUuT52FbJCXaJQoJge2SqHzN272
	rRTskBHpMT5POjPPAlEqidySlNzLXWQ=
ARC-Authentication-Results: i=2;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ovTuf6hm;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of devnull+topalemirfaruk1.gmail.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+topalemirfaruk1.gmail.com@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5034760F96;
	Sat,  2 Jan 2027 11:45:29 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798890329;
	b=Gwwbi+m6ktI7QA39CQgAeU1g8hWu7GXQcha2Ql2SNcVyQK1bbxqnL/f3Hokjs9wSP0V+
	 0zGKhb07odK1nYGyvJ3K7TILj2memAidP+XCIeVD7L9rbFN0WCPlEP/IBCoMdvT1YXMzW
	 ukS5FQYIE6MFKCfFn+mxk/sVGp72idc1rvsAnznNnhjp65n8Lj/xZ6StSxrM5NRCUeNJ8
	 LEjg1r1or444WhOHWHPIwDzoW6/mRYIrwzBeuZzTvUY9ZYfmPrb0gUXqN6Kyg3sLNmC1A
	 x1ROSYbq+ZVVE3O1VHbAHPXupdnVvscF8oWhw/CRSDrczAcZPVy1Hc4pHxlKozWmyoA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798890329;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=eyYfmW4em7WqSqNuYb653wdHZYE4JpuQDlu1L1+ZUa4=;
	b=ae0VYhpD6hmUE2ECcVd41cmfiM4kAjdonEurCvJfSnBw6GhT5ei1ocQ3vIa9U1o+GBTM
	 +Z3r+7I3NH7E9dTRLfUr180UuGXYwilI3p/A1PsWZjLELIaa+ButccRIuhhYEM5OrQ2o9
	 pTcAQZ6Gx0jYIz4n3Fv/yxVFmKYjQIjHBBQuW7BESfD8YWXOVfnSLjNV4a+35ccwPBTIf
	 njaNCPSxFD2LTe6A9k1czHNzJXiI51vo7S87gBkQeXFSSi7zR0nx1SyaABJtVBc48cFoH
	 lCI8DYEUZElf2xaU5ktOC90X306zskUsfrzScXpOqVaSB8zTWotX44qmaDfeUEHCMuw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 81C511F000E1;
	Sat,  2 Jan 2027 11:45:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798890329;
	bh=eyYfmW4em7WqSqNuYb653wdHZYE4JpuQDlu1L1+ZUa4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ovTuf6hmBCBD2oofP3l3rMl4s+1JHGoSpGLF2bzNqw88AJ2AGoZEOUJ6ippeWwhLT
	 ueLA/mQ1v7a7EQMZwZkI0VKGTEe4gFXuW5thiWlxYfVyU1YmkMMETK/BSuRLLUKy54
	 ZcuLy+XENnlOAiIXye3fCGjTj2ExqJzTCW/zw+5PyPnUSdDnswT9Qfn7Dgzn+CT+jY
	 VstkXNAdSA3oSFmRm8oQd8KKyKZGDPmQHkmAprm0A4lngOUTEvXoATRFblxVOaaQCX
	 sY33cvzT+r2o5h52RzI1+xAkA/5SHYq/L0lwCNWMyXpI8F1W0qkB7WehKndrPgVa6+
	 03bX2mP9jeRxw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1088459570;
	Sat,  2 Jan 2027 11:45:28 +0000 (UTC)
From: Emir Faruk Topal via B4 Relay <devnull+topalemirfaruk1.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 14:45:29 +0300
Subject: [PATCH v2 3/4] tools/mm/page_owner_sort: avoid reading before the
 record in get_allocator()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-b4-page-owner-sort-fixes-v2-3-98ae62354c64@gmail.com>
References: <20270102-b4-page-owner-sort-fixes-v2-0-98ae62354c64@gmail.com>
In-Reply-To: <20270102-b4-page-owner-sort-fixes-v2-0-98ae62354c64@gmail.com>
To: vbabka@kernel.org, akpm@linux-foundation.org, hannes@cmpxchg.org, 
 david@kernel.org
Cc: caoyixuan2019@email.szu.edu.cn, linux-mm@kvack.org, audra@redhat.com, 
 topalemirfaruk1@gmail.com, ziy@nvidia.com, surenb@google.com, 
 mhocko@suse.com, brendan.jackman@linux.dev, liam@infradead.org, 
 rppt@kernel.org, aquini@redhat.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798890327; l=1875;
 i=topalemirfaruk1@gmail.com; s=20270102; h=from:subject:message-id;
 bh=4aXnCKnay76xsbqgA/dwBN4KD/aOdhrP+ZTCLIgxR/4=;
 b=inXOSvDyS7xAcmsh9nFNIU72vc96K5t5pI9y0wwM/5mqVKwcBuNYetl7SGAnEREkA9Ok5Zl44
 KAmnH123eiuAot9e+QiycfvMQcsJKDzN+q69/FBfzXY9Qj/5YgHphTb
X-Developer-Key: i=topalemirfaruk1@gmail.com; a=ed25519;
 pk=sJyGqxY2+7IhwfepHMbk+wkQRiIqWUk3jbsPfB4XWlc=
X-Endpoint-Received: by B4 Relay for topalemirfaruk1@gmail.com/20270102
 with auth_id=2091
X-Original-From: Emir Faruk Topal <topalemirfaruk1@gmail.com>
Reply-To: topalemirfaruk1@gmail.com
X-Stat-Signature: qgo37k56ygs3feo9sra96q9t4ru5i9nr
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: E6BFC180002
X-Rspamd-Server: rspam07
X-HE-Tag: 1798890329-736890
X-HE-Meta: U2FsdGVkX1+lP2AtvytayftzmhVAcRjMNdC8TE4MHCxlB84ngW9RLKoQcJxWQnA4+a5BmpK7UU8dyz68rwlaqLld6rwcVwCahQhbAza98Ipz5f1rf/ectv/TbBUORcB+6jXqus3aWh4COvbjqQDOI1fR0kPtNB4P8nvW7/slfPeZT53tMhscOKFKv5ecSyBoYuq9ik7072cC6dXl0SxyM8nQXCccGNPYM4HVlunz83x2N7g7dpYMVL7Ix4hWwJWmzHZYd+AvdGxhCK1V2zeeXzO+qNF65gTeVH2oXVsPfZAXO0/0p8uMTBIYoE07yYOMlaqokOp9+7wN4vKoUiGllBarEuhornc8PxfQTdYKVX6376VINTvg84gstJ3F4F8rrqH8kPVyO2kMz/x+mE3r+Ocdlg0RBuzQ7+Hc7FTv/eAtU4VQINzEF+bMOfkCYDWdQE6JzDpnANsyanKpTL+Y6tP/TCgynf/0t5SmL4lSwCQJfnPCMveMMTT++z2KA/YU78Te0xwk5YPv3nOQ3A5RF1+n1Fw6hoGz3Mb1pWquHxQdseZxEWcK+ItizU/w4IIn7nVzVELgGJvZ1lPAV2nlCWR+xN7xKcj2gl1sJym+a2jcNSNgK77eztsGaUoR3KSuvRa432hDWzRcaK+2lWo2IGrbFBkiagpUz2FsCCNRXCMuMyiRtWnO/Prb9ImP0qnlEmUHBn7DCOke0YrWM0hW42J09tZVkQQVKTL092IvXeGMKGua09gw/9wLW8x516VlrpYs+PFnPeXgtCr7zzs7Ndts49c+WgkvYOVaL9aOP4Pz43YkQ9Bv/B6VDvPVJJdHISFXp+cuZjmT9uhR2O9ZtybBclIdtgzGny63wAM26mSRTiNB3Nb/4l1URV5a3ABEpkZRfKEY9W6xJcOG6y77PhQQBB91p1tVoeE8bbt6YwUdy1nhJE7YPOyV80ZcKdW7wz+entIUyDGdFiBiM6G
 O3qfkViZ
 swZcE4GnflMjfMgUVEi9YN1cpBhNpuiNJcjYmcMObHOf8D+wjWjUubPO8laz1UEMmm136L8bfn2So95xvAW1A/xppLtXj368kRQ97do82kvUE0qN8P7PVjoAUiFxwypkDptRQwrIjcRMNW+xdXDTgYiwIOWtbjrnUgytDIKi9lBgSewU7Q/rxrgCWNTkrWla10b2s9+/VHuIk12pLrbqS1hFQoH1wYUIZdbhAsSu8BjxQ6qIsN4O+PBs7rDpgUJK2USsZoLvGee4rQaIwcqfE6trwzW9ttVt4hxqE0tVZ7MsJNj9lFUR4MFA0G34TfxwhkCKgCipMB7S/KHozvMe9ous/lqvXwa0+O9dfZrRP5qUAdzAeCxCTu1c3p+ip/46+toVY9it/jCoIPl7ZcqcMf5AZjQfCWEPgjirO7Xy/X0BUsLkxJsYyRTImN9E6C7NUEEFqi7aXApmBwD9o4KKbxZZVuh3yzo9d8oL+0usioEYbEhrGxwc5Atu1LepKEe1ZY/vElCsVc8yW6fCS4VEeI8CCa1qeUt1LUhnLJokWiN06FlBwuKCY32yfDnU7uBLItcTljIBmHL5SqPUuXgWJClZudajBvllv6OgkiLf7budQK5CsDmr0jJzJDBqbe1QT49zZF3wJeAC0Sc1AUjS0bN0VbXyGddRnKVik53dMfHC8Wl58fV42MAZDzBpu0lcnDDPNRvX/GaAVV0tnwujtc3B4BKSabtZcGCmgkxUwGYt88XrCprGnafvD5FyOa6lc8r/NqeKfPR8MK/avtwvjdnuY1Q5Z15/EfI8cWfUhWiIi8mWhc0EjzZsovYpWQm9uI+ddX4YyPSPY9/aafX/kp1r6OLIxqncB5J6o6EGzHS4WnjgsEWOBYaA3aati2lNK3cosNymS+w/1GTcFd3Ma/Qn0hEh6wmbRunsqW0JKM6sSu9Y6faI43h/DZbL9F2fWEB5SgvWEAQ1rQmtbogtJXXACxBsu
 llDaCcGA
 nh8WNTx31f4oRpeGanbTLdphzfqf91ed75KqFNmoEQ/P2N3Z39mdV2tDIAIHiK/3bvYxnd8DHjfJ9Jik+vaeT6SlgRd3rGp+mD4wJdDBomLDu2uOP8H4SQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Emir Faruk Topal <linuxgundem@protonmail.com>

get_allocator() decides whether a record came from vmalloc by walking
backwards from "__vmalloc_node_range" to the start of the previous
stack line.  Both backward scans stop only when they see a newline, and
they do not stop at the beginning of the record.

If "__vmalloc_node_range" is on the first or second line of the record,
the scan walks before buf.  AddressSanitizer reports:

  ERROR: AddressSanitizer: heap-buffer-overflow
  READ of size 1
      #0 in get_allocator tools/mm/page_owner_sort.c:501
      #1 in add_list tools/mm/page_owner_sort.c:608

  located 1 bytes before 131072-byte region

Stop both scans at buf.  If there is no earlier newline, treat the
start of the record as the start of the previous line.  Records that
have a preceding line keep the previous labelling.

Fixes: f09654bb8812 ("tools/vm/page_owner_sort.c: provide allocator labelling and update --cull and --sort options")
Signed-off-by: Emir Faruk Topal <linuxgundem@protonmail.com>
---
 tools/mm/page_owner_sort.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/tools/mm/page_owner_sort.c b/tools/mm/page_owner_sort.c
index 81ec8192ca..a277c930ea 100644
--- a/tools/mm/page_owner_sort.c
+++ b/tools/mm/page_owner_sort.c
@@ -498,12 +498,16 @@ static int get_allocator(const char *buf, const char *migrate_info)
 	tmp = strstr(buf, "__vmalloc_node_range");
 	if (tmp) {
 		second_line = tmp;
-		while (*tmp != '\n')
+		while (tmp > buf && *tmp != '\n')
 			tmp--;
-		tmp--;
-		while (*tmp != '\n')
+		if (tmp > buf) {
 			tmp--;
-		first_line = ++tmp;
+			while (tmp > buf && *tmp != '\n')
+				tmp--;
+			if (*tmp == '\n')
+				tmp++;
+		}
+		first_line = tmp;
 		tmp = strstr(tmp, "alloc_pages");
 		if (tmp && first_line <= tmp && tmp < second_line)
 			allocator |= ALLOCATOR_VMALLOC;

-- 
2.47.3



