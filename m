Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94861606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 09:04:23 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 724966B05B3; Tue,  8 Dec 2026 04:04:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6FAC36B05B4; Tue,  8 Dec 2026 04:04:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 611C76B05B5; Tue,  8 Dec 2026 04:04:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0B0346B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:04:22 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 99A2140C0C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:04:21 +0000 (UTC)
X-FDA: 85520229522.22.B005B66
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	by imf13.hostedemail.com (Postfix) with ESMTP id 97B7E20004
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:04:19 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=none;
	spf=pass (imf13.hostedemail.com: domain of jgross@suse.com designates 195.135.223.131 as permitted sender) smtp.mailfrom=jgross@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796720659;
	b=exUvw1gt25VjIb2pF1EXZxcmHUotXbgAYC2ZFEOwBMN93RZWA3pildCoc49kL4eVhDQXlL
	DaCmHAsCSGcJHE10mqdk9qN9xfqkXIbNcJjm5DRTZRMxRS0uK/UZrFvrclyPSoCnle6SIZ
	VHZwS9ZS5dLmlaDZYkeIpMa22v3kJQE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796720659;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sPqNJX9TLh0dDF5MAEm8MVyVcwWpc+Iewdql9d1Iv9s=;
	b=Ww2HbxmAExClOXIRhMU44pMfLXv2+/BAKLnCOSDx+V0+yIO+T6SF7ZZGvHUNUzx6YXvvbp
	v1CY6nsatDRMnAkO/MmkOZwVTAiPcZAEynh2ZcWF0CvTPEE9aCKH8zQg0AzUBKz3o0N91U
	TqxR0fyTkL8IUGMFtUMj9L+X4v270P4=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=none;
	spf=pass (imf13.hostedemail.com: domain of jgross@suse.com designates 195.135.223.131 as permitted sender) smtp.mailfrom=jgross@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 758A9202F8;
	Tue,  8 Dec 2026 09:04:18 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 144171339F;
	Tue,  8 Dec 2026 09:04:18 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id eFQmOBHIF2u8SQAAD6G6ig
	(envelope-from <jgross@suse.com>); Tue, 08 Dec 2026 09:04:18 +0000
From: Juergen Gross <jgross@suse.com>
To: linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Cc: m.v.b@runbox.com,
	Juergen Gross <jgross@suse.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>
Subject: [PATCH 2/2] mm: Don't over-/underflow lazy mmu mode counters
Date: Tue,  8 Dec 2026 10:03:42 +0100
Message-ID: <20261208090342.2546852-3-jgross@suse.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208090342.2546852-1-jgross@suse.com>
References: <20261208090342.2546852-1-jgross@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Pre-Result: action=no action;
	module=replies;
	Message is reply to one we originated
X-Spam-Score: -4.00
X-Spam-Level: 
X-Rspamd-Pre-Result: action=no action;
	module=replies;
	Message is reply to one we originated
X-Rspamd-Action: no action
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 97B7E20004
X-Rspam-User:
X-Stat-Signature: oa6cxen8fiph5sysdakwyhj9inajh3qk
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796720659-752652
X-HE-Meta: U2FsdGVkX1/VzE68HwwRQ6Z++EULMtiI71tA9Y4PvPE/rkU85GLNy4vYcUOVwNLCi85XW6MKq8jWhjt0BlN91DfTJimuOxVGBFfQW0IccPIpAR93t48pQI/ILhUP4ts8O84iykjSer/fcTpT1npWycnEI75Ih3awnFVZyCzR3cKGv15lUNJDtyFqmWzjyzrmgiVWA2LScAc4FFVXI052nQCJZibAZBwWnbILj9UWfMrEL9kQZpiBBGuZKRpCSlNJkMPW+oAST6Co56DtUoy2yAj+Oj+i2AARQcJ8kZ3AAeU0sTqpTZThlTGeW60JSosOYsTlVQ9c+hr2zxbyiqNQAptTZ080OGl26es+/x8DRiVpxNXHs/h+j4owGUNygXHZG9xHjgVm0QxJb3BumgX9KvTjv3+GV6gHeRIR6euq3Q72EcDrxbCnA5lvrDKKw7pEvF0LKJ7clhbkhWk3xjv0/VCSwowupvnma+1D2tysIZ30S9UxVOgwqYIISSDDcKwiPczAMGvQvTWgsre2h5zpP7N3yDwzfmpCeExSSr8URpc60iL+7gAx1aZ24c2asbR6dzLj3RysH7lOfDsQx0vsj+33XLrCypi1u4FdtFQA1psZR6pJwGf8ayG2JY6qlI6bgVEvTka0uiYCgXpeJSlhy2xWPGR/403aPp40ONiiUlrENcmI3qZx0PlRc4ONX0fn/s/gxTu8Ibx8Sk9SJD8REpZG0MJQIxMkpgfQNNQikxZEFFJznhkwVclV6UwtDZ0AXxjtezwuufnzquYHZRLbaoo02ePC7N5TgoGtu5CcUeJex4VYxFs7vsY7SQMBDM9+mo3hGywn91eUlxTIDqhQLt6hVIZ97jC81oJI+siGGb7BaqlWZyJckXC2nKavooeNRQ8TGarZMcq4N/0yEO16xri6e2pi64Ol+cSJY6Lut9UtR+2kJxH8uIijEb3MekuhmTlWC3QNXEDrSg/58cH
 V9xo+NyQ
 sIwf4XBOuDfAiDjyE9iwaaSM2zbC6pc1H5R5RYtXE0h5SA6RIPN3hlFfsoYDuCqKXrdEVLa5FycrdBRv4RifmcNkv6VdCO6+JQQOzYjEupM9wNYti/+W2n8dDoe7/rTRSxJ/S+qc7kd1C+ZoZMvHQill+blQJhOnx59kuj2IOzXlqfxX1hqvZGAiz482VVVLTcZhnWwTkW1klx87FoQcar0Rr6lWgw0BO5A9y
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Avoid an over- or underflow of a lazy mmu mode counter (enable_count
or pause_count).

Signed-off-by: Juergen Gross <jgross@suse.com>
---
 include/linux/pgtable.h | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index 66d369870a74..a18ba5b961a7 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -266,9 +266,9 @@ static inline void lazy_mmu_mode_enable(void)
 	if (in_interrupt() || state->pause_count > 0)
 		return;
 
-	VM_WARN_ON_ONCE(state->enable_count == U8_MAX);
-
-	if (state->enable_count++ == 0)
+	if (state->enable_count == U8_MAX)
+		VM_WARN_ON(1);
+	else if (state->enable_count++ == 0)
 		arch_enter_lazy_mmu_mode();
 }
 
@@ -294,7 +294,7 @@ static inline void lazy_mmu_mode_disable(void)
 
 	VM_WARN_ON_ONCE(state->enable_count == 0);
 
-	if (--state->enable_count == 0)
+	if (state->enable_count && --state->enable_count == 0)
 		arch_leave_lazy_mmu_mode();
 	else /* Exiting a nested section */
 		arch_flush_lazy_mmu_mode();
@@ -317,9 +317,9 @@ static inline void __task_lazy_mmu_mode_pause(struct task_struct *tsk)
 {
 	struct lazy_mmu_state *state = &tsk->lazy_mmu_state;
 
-	VM_WARN_ON_ONCE(state->pause_count == U8_MAX);
-
-	if (state->pause_count++ == 0 && state->enable_count > 0)
+	if (state->pause_count == U8_MAX)
+		VM_WARN_ON(1);
+	else if (state->pause_count++ == 0 && state->enable_count > 0)
 		arch_leave_lazy_mmu_mode();
 }
 
@@ -362,7 +362,8 @@ static inline void __task_lazy_mmu_mode_resume(struct task_struct *tsk)
 
 	VM_WARN_ON_ONCE(state->pause_count == 0);
 
-	if (--state->pause_count == 0 && state->enable_count > 0)
+	if (state->pause_count &&
+	    --state->pause_count == 0 && state->enable_count > 0)
 		arch_enter_lazy_mmu_mode();
 }
 
-- 
2.56.0


