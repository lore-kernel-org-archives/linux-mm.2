Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A8268606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 09:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Yo9RUh7m;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Yo9RUh7m
Received: by kanga.kvack.org (Postfix)
	id 723AD6B05B1; Tue,  8 Dec 2026 04:04:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6FA6C6B05B2; Tue,  8 Dec 2026 04:04:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 610606B05B3; Tue,  8 Dec 2026 04:04:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 3FDC06B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:04:11 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 3EB2BA05E5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:04:10 +0000 (UTC)
X-FDA: 85520229060.01.DACC2F6
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	by imf23.hostedemail.com (Postfix) with ESMTP id 4DBB9140008
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:04:08 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=suse.com header.s=susede1 header.b=Yo9RUh7m;
	dkim=pass header.d=suse.com header.s=susede1 header.b=Yo9RUh7m;
	spf=pass (imf23.hostedemail.com: domain of jgross@suse.com designates 195.135.223.131 as permitted sender) smtp.mailfrom=jgross@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796720648;
	b=ndtjc9JfpixbuO9ao+BvEx8aiN6y1rD680Zl1VQFu0n0lAPKApe0E/8xzUAl95yv78ExLe
	5xTo6o6HbyyU7u4t/e7TFymdK6pfRDeJgy65wPn9fLBZBxU+QSp1geFW1+HNQGefP0cAf+
	Frla6SPTPeoGDQJjLBIlTDzqnyAXcZE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796720648;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=xF4G9LGoW/WdjceCzTJDH084L01sYrB8dQlA7XSlsWo=;
	b=hPpJAamkh30Ty2Wow42g7wfdcxQdYJ9etCYaG2UTgjJBj3PI4Y7/k6cA4UXzxggDJTbY9w
	uclzR6+Ij5OyLHG0usbMGV4m5y2z/hM8bH7LHnmm1fl54/DeZsc/xQmcNCqLvjyjVGOvP8
	g+8E6itCORq2hTHB/BttC8lwK07u4SQ=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=suse.com header.s=susede1 header.b=Yo9RUh7m;
	dkim=pass header.d=suse.com header.s=susede1 header.b=Yo9RUh7m;
	spf=pass (imf23.hostedemail.com: domain of jgross@suse.com designates 195.135.223.131 as permitted sender) smtp.mailfrom=jgross@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id C312C1FDD3;
	Tue,  8 Dec 2026 09:04:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796720646; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=xF4G9LGoW/WdjceCzTJDH084L01sYrB8dQlA7XSlsWo=;
	b=Yo9RUh7mG6ldGQImf8aRuhEC4bd6VcDBqJ/DENvozEKrWFSz31gE2HP9BAEFhUYNgrliib
	VWkitGHX7Bs1ds2RXleV0nW0cFJFAej8D9eL56uO6aVHgOAxqe6dSRMKJ5+2d5pS4CMdps
	P+Qghhb+RQS6W0EXL6tY10Vt7oGkz3Y=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796720646; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=xF4G9LGoW/WdjceCzTJDH084L01sYrB8dQlA7XSlsWo=;
	b=Yo9RUh7mG6ldGQImf8aRuhEC4bd6VcDBqJ/DENvozEKrWFSz31gE2HP9BAEFhUYNgrliib
	VWkitGHX7Bs1ds2RXleV0nW0cFJFAej8D9eL56uO6aVHgOAxqe6dSRMKJ5+2d5pS4CMdps
	P+Qghhb+RQS6W0EXL6tY10Vt7oGkz3Y=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 08CC51339F;
	Tue,  8 Dec 2026 09:04:06 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id /O29NQXIF2unSQAAD6G6ig
	(envelope-from <jgross@suse.com>); Tue, 08 Dec 2026 09:04:06 +0000
From: Juergen Gross <jgross@suse.com>
To: linux-kernel@vger.kernel.org,
	x86@kernel.org,
	virtualization@lists.linux.dev,
	linux-mm@kvack.org
Cc: m.v.b@runbox.com,
	Juergen Gross <jgross@suse.com>,
	Ajay Kaher <ajay.kaher@broadcom.com>,
	Alexey Makhalov <alexey.makhalov@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Boris Ostrovsky <boris.ostrovsky@oracle.com>,
	xen-devel@lists.xenproject.org,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>
Subject: [PATCH 0/2] mm: Fix lazy MMU pause count wrap-around
Date: Tue,  8 Dec 2026 10:03:40 +0100
Message-ID: <20261208090342.2546852-1-jgross@suse.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Score: -11.80
X-Spam-Level: 
X-Rspam-User:
X-Rspamd-Queue-Id: 4DBB9140008
X-Rspamd-Server: rspam03
X-Stat-Signature: mibog9cziyk33kcfus4i1nec36qrbpdk
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796720648-800841
X-HE-Meta: U2FsdGVkX1+sK/EouecPAYjXlLW3MZhaPfEGS6GIMH0sidisvABvlPNBPZmIoX0F6PK/DLW6ksdADjVq3lk7U7i3HJILoYsMPtYV8Lxkzg0mFy6K/abbyTC6NUeezQzzHgok6PkyNUR2FiX4XwX8UTncdjlI2NhGXIoZOvEypSXSMYQ51vnBk7hmziWiyFLMvv2UNKCZvU0rSd/q/YPXjDsiDfPByI22Zw82Q2NZLTUmqx4O723CKGMjfhtKEh3fIRa8MSwrv5F6kKPUe2DrozFmpja+rAG5g3jRWl7jIJj/C5z9gkNXFppuWIexEHuxXqSuU0wivr54VRqESw7e96EHb3z83JOYw/RYRQrEoJMI+Vg+HtcaNk85Kf4Fr084akl7N6KcGdJt3RRwBjy2IkuQaopl0h6J0k0LpjYZWfia/Ay7Ov+RgEoIYQZJGcSlvFd9m2NavBYUpe6Q3UcDDVxfiuskQ1F//vSfPAnmWF4x0V6Jn07fbDfP8vc3qvFmUZqY6QElkFviL8fpaWfokuin3lNt3wSj6KxtMl9/Lpb8iDrm/5GhztvRdJ/FE2dcov6duSX4Q9H3a5pMl1UQj8XM9clXYOqf2WRd4NExpecBHnmfGYv2hAnKyDF6zNllIX975vRb42L3EetEQ1CMa394o2TIEeaslWv2dyUC+pphf0NihSzUg+jweKi2EGoIOiKd/khs43yYOnJuNYHWNC0EJbAawUIS7MYKk1kCkEzVeWe5ELhhjoBwsShmqpWNaULYMwSnASI/NfLhZaXwiLYHuQZo0cIc31E6ZVd3HVe0DVrhfJqy7ANtCgfy3Dg+gfq070ATjsG3atp7AKycBwI4WqSVlXgtUBQce8xJilLhKegpF04IoxNwH9OXZbsgc+PLIWfttgiLqzaca4AvH539ETVLoaJf0052+gOse6p0ZeIC16a7zAe46oDviJ96QUHYy6bSSSQtij/EJdH
 ROW87X0f
 crRQzEtD8SGdStau5ThpZepbZMPYUffFcfHPPddXkQYwcLDDKDlDpwvW1y6fGE2ffMH8m+3oR6uE1KQsXAyJCQuXt2xoz2F+xrrnu1TOHjrrILHo4w90hXLZUiVX+huvGpI6EExekCeH/mkz7pJDsPJcy0wz755MoH93B09PjpXSKdaKt2LlL6yjT7QqogB/0Ujht3s+SHCOl6KCT7U/3dMoUWDcMxDMKfF6xbV6LU29HGtzcrCO4/tMDsnNdxOzGJU/N5YD928gCXqS56KWmrssmbMCDxnV51WA7Bk6MHF9LS3fGSaZ6tsq4jl6KhdEqxg8WvJKDZCVxNBv+zeHOjqz+9H7OVjirNJlQvVB+y9R0cw65Nm1YHaWLYgUm4wAgApe1zu+WgqlcbgMWPmtDnFCncZ2JReMXJ4d08VLqRXkZ0/qPrUrIEFNiT3cEw9sbTwAYG7z7aZOMf6RGgOoLHMgd9w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The rework of Xen lazy MMU mode introduced a regression regarding the
creation of new tasks.

This series is a different approach as the original suggested fix by
M. Vefa Bicakci [1].

[1]: https://lore.kernel.org/lkml/20261102-xen-lazy-mmu-v1-1-d99a3050b76d@runbox.com/

Juergen Gross (2):
  x86/mm: Introduce arch_lazy_mmu_mode_init_tsk()
  mm: Don't over-/underflow lazy mmu mode counters

 arch/x86/include/asm/paravirt.h | 10 ++++++++++
 arch/x86/include/asm/pgtable.h  |  1 +
 arch/x86/kernel/paravirt.c      |  2 ++
 arch/x86/kernel/process.c       |  2 ++
 arch/x86/xen/mmu_pv.c           | 10 ++++++++++
 include/linux/pgtable.h         | 17 +++++++++--------
 6 files changed, 34 insertions(+), 8 deletions(-)

-- 
2.56.0


