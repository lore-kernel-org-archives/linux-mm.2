Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E1B2F606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 09:05:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TLBxfX3R
Received: by kanga.kvack.org (Postfix)
	id F3C236B05B4; Sat,  5 Dec 2026 04:05:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F13096B05B5; Sat,  5 Dec 2026 04:05:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E4FCA6B05B6; Sat,  5 Dec 2026 04:05:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C47AE6B05B4
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:05:40 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D67431A05C2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 09:05:38 +0000 (UTC)
X-FDA: 85509346356.21.F8C33CE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 48F6EC0010
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 09:05:37 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TLBxfX3R;
	spf=pass (imf28.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796461537;
	b=APukqXAhDSAzM9pdM6iYMcTGnOTt/P8PfkVPvN323JeQYGUXY9bxzEM5e/u0i7IcfKHmXm
	amwnJuvTkrxx50Q6jlerL0Px1eRLSUZ+BlM0bxtT6NlZUxYpMWDi5CjWt/pAm3riHC6y9S
	B9YWXK9uMDAabx7WAFand+pL0h5/xU8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796461537;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=NfA9EV0lkXmaZM2bac5+VnnHaeE4wxde6RImjy6pmM8=;
	b=1D5YZCxPhKToAZtwWvv2MqNqUP2Kkhgs0MjAwbZciQtFP+y1Tm71WVUXsJ5GLqs+TTKBtl
	ekxEB7XXwWYVGV7WKvh9CeXL835EtK5Zb6zuBlLjljEZaQnQ8hsdK3aw5IcsfIPI6nkpgE
	6Y+NnsnscUF2mFcw+9oLMfx0szC7f3c=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TLBxfX3R;
	spf=pass (imf28.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7F30A43A51;
	Sat,  5 Dec 2026 09:05:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95CD31F0092B;
	Sat,  5 Dec 2026 09:05:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796461536;
	bh=NfA9EV0lkXmaZM2bac5+VnnHaeE4wxde6RImjy6pmM8=;
	h=From:To:Cc:Subject:Date;
	b=TLBxfX3R9lmGQMerXl7BWq3QwuY4CTsAIh12XxzECmNr8DZxT1nyZLYpi8Wdy09YJ
	 QvOnAOMUzjW3o/5S3sKrRNVUt134S9Zsaeco4P6vWZuCoov87FD0SbFIPdrjVfvTPr
	 ZSkPN/UhXbujVVLixFP2HCumCzReIaWHjAkB6XJdf+CWNu8cjCRwFVNIjjweybvQtT
	 8SEx0WIyESRuWHYr/CDljoyUhk6hcLs1cnWn1VNsvl99ekJCfkPALFvPf//UToufTu
	 JPvZ7guRXNMGzl95gpfvuZfzheD4TCWondOYQavC9nmbhne+nuWhzWuyF4ApMTKTWp
	 Fd6klcu6q4UMA==
From: Mike Rapoport <rppt@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] liveupdate: fixes for 7.4-rc6
Date: Sat,  5 Dec 2026 11:05:30 +0200
Message-ID: <20261205-fixes-2026-12-05-5c13201dc2e0@rppt>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 48F6EC0010
X-Rspam-User:
X-Stat-Signature: 17itkezinsupfcw4tfuebqicj3z59dtu
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1796461537-863894
X-HE-Meta: U2FsdGVkX1/IhGZtp1UdPCNHiGuy+7CWfMRQRk7jU+HHfkcSRgwAMy2e5LKob/y+pjFyKaLK68EuSzMUFnopYxXRMjXIUX9ZiyN7Lqeyhcc1AvLsl8BhC+gRba2l/LzQZZSAMtCVO5090N2isCytEqxpDxt4E+jCWKK25ynr23pOgPXHMr3+AhMWkOVRB090q1cd+05zPTWTo7jrQ8n5JLZiZu6W/08r+wvA3oeCN9KemYPf9yoK6EMTI6jyCbiTR4Ebahv+abQvIDumwHODjmD0jJEk+3JudPvbemREJKV5a4qaaTQ4Zy6wIOQW7VvHuw5pICJUmTM87gmDv5RvKFUS8HB9Jmgex7B+A0DJnFBzqrBbBn7H9+K7tMDs4w5+1vByTYxBkPE1xnlwjJytZXPAf4TQdBBVWSijDp7/ztban1hB5k/XKqj3zPDepU3ln2trSAAezr2tWyIqbFoYdQnGbo4y2rpaa2FBPWrh51PkWY+tZ7f3PDzjBqxbl4sBuX3jQV3Orjey2lsB2qXDJ+6xFmG2RssKZPZ9YRae7bUKzim1vyYXIKxqrfK3pFb5QoKShGOGGJ2QzkDwwU91Lk6gM1EMrE1LVTHZdbrQa6OdYZJrVu/l7pB7MBJSsA8GgMw6tqRSfqqTqVXzxz5XcXAR18EC9b4QJZ6B0B6MC+yTjlYgn3pxtBlwmoyXFOZv1K/61YwpLVFlcm+Qy3MJCi5Du9+5JwjLIUAc6VJf2EpNdIaAPG8vdgaM7JER8Q4d+3hkTVRFENBL40MGrwTa/S706cXtHFs3+frG4GGv85UWSCAVSgCreiL7Kozvi89l2y76md9CxsdePEXd2WCKuDYBQSk2w2BUGt77qlwmBJBb3jFyPx5D9pV+DAAJZQP7LV7lOEeJCqewA9gQYJHtaCehj4fl7a4eho6e8SaQ9wFlqEENSHuVt8C+cbAt+7t8jRIfXjM7J6iIRNBm6J7
 fXqqNJ2d
 aenR3ZF7Egrlt2U6aNuyZ9QyvjOhydLD4rHzYLw+Gn/hK4EDnHKGfnyJOSp1o6phB00RB4wbY70I0WihL+dx/Es0Sww/ALb0Mps9DgEHu3IvvJ1mfniv1/8aQxtR/uf2yib3HHdFztjPazGCMZZnauniOSUdApQd+cgUDwAzhZe32kLXRtrX60w0TxmztIGUILSWEMWyShbjLb+mgrifIb3IKcVZZqcLnWrpk46MH6FEucRi/NuTZYJzkp2+nMtbsHTzcDvu4eo5kKKJq9eLRXK3pqVFq0Zs5Fqj/ArVuY6LXOydOVr/dQurdoHZC0uSXufc0CTdf0yGNOwuwA4TTUXyi6BATUXCHcQ2i8zhr98xdUoRXABBkjYeoD8yUFqzrThQ5m0JGAIjlqgWOgpdXtj8e0jehoprni2X/lQMcHohaGKCPVTwG0T6vH0ExmPYxQehK7iI/T05979Id4SpxKHlJ5v+rJreSBUZV7Q6VOrMFS/R/zp6quNlq5Xz0C1N8hClY
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

The following changes since commit b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f:

  Linux 7.4-rc4 (2026-11-22 14:57:40 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/fixes-2026-12-05

for you to fetch changes up to 5b8a3f8fc1e81bf5ae4c77e8b644a5e6883466a0:

  kho: don't fail kho_init() when debugfs is disabled (2026-11-29 21:33:47 +0200)

----------------------------------------------------------------
liveupdate: fixes for 7.4-rc6

* A failed kho_init() on a KHO boot frees kho-bootmem memory that is still in
  use and  panics.
  Free the kho-bootmem areas in error paths of kho_init() only on a cold boot

* kho_init() treats debugfs initaliation errors as fatal and because of this
  KHO can't be used with debugfs disabled.
  Don't fail kho_init() when it can't create debugfs entries.

----------------------------------------------------------------
Chris Down (2):
      kho: don't release incoming bootmem areas when kho_init() fails
      kho: don't fail kho_init() when debugfs is disabled

 kernel/liveupdate/kexec_handover.c          | 19 ++++++++-----------
 kernel/liveupdate/kexec_handover_debugfs.c  | 19 +++++++++++--------
 kernel/liveupdate/kexec_handover_internal.h |  8 ++++----
 3 files changed, 23 insertions(+), 23 deletions(-)

