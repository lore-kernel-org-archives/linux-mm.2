Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 18E9C606A334
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:17:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pvYoz7s7
Received: by kanga.kvack.org (Postfix)
	id ECC4C6B05B1; Mon, 21 Dec 2026 22:17:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E2E886B05B2; Mon, 21 Dec 2026 22:17:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C80726B05B3; Mon, 21 Dec 2026 22:17:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A12E86B05B1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:17:01 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 173F1A9A7D
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:01 +0000 (UTC)
X-FDA: 85570157442.22.E6BF8DC
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf22.hostedemail.com (Postfix) with ESMTP id EB372C0009
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:16:58 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=pvYoz7s7;
	spf=pass (imf22.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909419;
	b=CfIE/eeRZPM5VOWqIqdWV82LyOXOWV8woC58T2+4TEFtCczxTto9SE+YFIDfca6dlztrIk
	f5Ai0mL3+CO1QSmGQan2q+cKQtVAcWdRMDHnpi6wXHsxitSDbHoWeB5ZgbuLC5jgz0QZA+
	IV/vWiiMm78PWXByjRxy09FoX8tMhKA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909419;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ej+WTo+y3xTkkktPLxd9ilx9EAswI39N7W0mnW651wA=;
	b=Gdc2fvnPV5PCDI7+I4CCLvFLnvoOPa6+Es6Q6FB9GpAn1zkftFgwqhqQp8Gwcz04lq0M/9
	tPj9BnrPv53oJqfzt92yB2kaIcLjJtlFe752IO98gzkalN2FpKRqt4WA1c94ZkQ1/PtUFm
	2ppmOsHKGS4xxEdMsY/YTuQz1Q/n8bo=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=pvYoz7s7;
	spf=pass (imf22.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=Ej+WTo+y3xTkkktPLxd9ilx9EAswI39N7W0mnW651wA=; b=pvYoz7s78alJ6lJvyXVL3gGxpp
	Li8wuBy0MLkc03oQU82JigrX3A4gPN6NFKQNLJQgiQnCbwxFXrgo81Pr3SwUev0hMrpZ6Jw9GE3Gd
	arngjwPyjJtHw1aWWd1w3qeMIQDkJZ5GVRUapilDI9mhQaeoW/OVbI9VfRpTqVZm4SWGyLwOd8N1V
	idKqdlBDYCQ8EUsiJa5b2p9hApaXvksWUH9nePvHG2W9im8tw2K2w/BfvMD40Mgov0NI4zEKHrmEA
	4RbAJCAP2WNcfaNLrtjPpjumKwCxeVkbuuJzQo2ZP9nSKDloeuUGhdtqFEtpsErcbG8MfbT4Y0ApG
	GDIXjF9w==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqMz-00000009YH2-3uFH;
	Tue, 22 Dec 2026 03:16:58 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>
Subject: [PATCH 01/45] tools/testing/shared: take the word size from the compiler
Date: Mon, 21 Dec 2026 22:15:53 -0500
Message-ID: <20261222031645.121343-2-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: EB372C0009
X-Rspam-User:
X-Stat-Signature: pgeog9wsopryshxc6dy1hc39grbqgtzw
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797909418-768914
X-HE-Meta: U2FsdGVkX1/vSBmNjnpXdy7dYwmexJcgOk4xUgUsn/I/ugKPArZxyEi/RzDRCaKO36khT98UPtN5Z1SvsskmcEv7N+NaOlq1Zu0mKFExxZjyuSDgwRbdmEjCLVCFIT02HUYtjVG0Fe6c6n6XAms3cRW0rrRbhjLUU6LNI4PvjUIrsWERWNLJDWLJHS6yZD8TWUrwJ25C4MoqS3DUFBKsVWfN2+oBaZa0XCXrTTaGY8R9sMzKgIT+CLJaIaYFjmW1IgQ9f+IRIUcDxPxT8FZsAjM9qMwmhJ4WguYkSkO0U8HPr8vghIM9nTZzsE83NDRkd7t3Fhdu4V2tiAGrzh1yYLHy3lY9x6ntKgeLAMFR1nmX9NpqqFNZlx8Fi4rQz5karMj89437Ns0ZnZxSqMrkFi3s25WkfAWd5asP8mNPrD2Mpy3HvLhvSexy7IgARjPgFmjTIRbHvHsmaqvy8kuXFdmfk7a0RXnT6MxhraLS23hpWZhuRpSatA+1E1Yms7EZtZDaRnuoJ5KpEESyMPZRx5sn0t63fel2ZzGAQ+cBFTERnb2R4CETquhANKkn+iF81BG89XW1IgZkwaNsNSTyYnz6nAIINV2PnHxg4vaxhn7bZQItIAn1oK837iMUGSqLtLCX+p/ACEb1ldejdX7HtScTZ3LluyXCUcllWswKG3YK3vb987F9TGHDUYiS2XfQeXovfNT9q+l8DnMyggvzecKzAqAtiSVbM8OBAjN3XCphtYqm6/Cp8NU0NYP1rOvwTXuOHMGSGjTmjWl9Z8HsM44yC0h/tiHIGBu8tVMdaX1x8kxvDlnREJzs457bMe5Z27KEXPTq1hYRWoYChK5DRzi2+ozAf+qi68qoxYcZFE7+dHyMj3pyHK82jxnRBZw1Ram4zgZRNbqJyubuQcB9fpghhZDj2MNqHbjwgK8QxYPhO4vWGPui3ZQGRixh8T6Anrtv3vIZi2PrVKMIB3s
 YTnQeaCo
 vpWLa4VciG44PDN4cOMOiNh9JOhAcK9kGGOb4yIuHlwER4VYT6ozq8RMoGvWpf8eI8jz/IuZeofTDbWyvGDneBOQDjo5Yxa6Zov0T98IqCBBRBvfBr5DklFIlDXmm/eJSd2B1lZBSmjz1JYiFHTew3ioxIuAEMCnjFt1v23wYnC/pRPbubuxVc+PRLgIJn+CAokmuiBs7HgKch0kVf0zNs6FKoM0a3PsiGXX8Dj/9OfjEAHDwEMndkJCoXQrd4+8l5GsQk/BnHG4e9i1QYiSHiH616q2ct88a8QcatybRJ2H13LuUQZN+iDd9pJH4vMIm4HcqY+vVPluqCoChDW4AgVu/A+BCEHrzvtrzoquFeyYeL6Dnt7urbjTHaIQVincNmfO9/kyZ4TKSY+5P4zZ1X13XHjK97R6fqXJhXf8nBYmD3hDzKh8BnaxDEHALaKSPkiR1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The harness defines CONFIG_64BIT or CONFIG_32BIT from LONG_BIT, which
shared.mk reads from getconf when it is not set.  Where getconf is
missing, the generated header says CONFIG_BIT and nothing selects a word
size, so a 64-bit build takes the 32-bit slot counts with 8-byte pointers
and every maple node comes out larger than 256 bytes.  The kernel test
robot built the vma tests this way.

Ask the compiler instead: __SIZEOF_LONG__ is what the objects are built
with, and it already follows -m32 for BUILD=32.  Stop with an error when
the word size still cannot be determined.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 tools/testing/shared/shared.mk | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/tools/testing/shared/shared.mk b/tools/testing/shared/shared.mk
index 5bcdf26c8a9d5..4d3c530617856 100644
--- a/tools/testing/shared/shared.mk
+++ b/tools/testing/shared/shared.mk
@@ -34,7 +34,12 @@ LONG_BIT := 32
 endif
 
 ifndef LONG_BIT
-LONG_BIT := $(shell getconf LONG_BIT)
+LONG_BIT := $(shell $(CC) $(CFLAGS) -dM -E - </dev/null | \
+		awk '/__SIZEOF_LONG__/ { print $$3 * 8 }')
+endif
+
+ifeq ($(filter 32 64,$(LONG_BIT)),)
+$(error cannot determine the word size; set LONG_BIT=32 or LONG_BIT=64)
 endif
 
 %.o: ../shared/%.c
-- 
2.47.3


