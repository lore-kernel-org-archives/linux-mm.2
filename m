Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6A195606A683
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 11:45:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UsTjtjAC
Received: by kanga.kvack.org (Postfix)
	id 5C4146B05BC; Sat,  2 Jan 2027 06:45:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 56DC16B05BA; Sat,  2 Jan 2027 06:45:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 39CA76B05BC; Sat,  2 Jan 2027 06:45:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B331F6B05B9
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 06:45:31 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 39FF3A04B8
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 11:45:31 +0000 (UTC)
X-FDA: 85611355662.29.350C5B1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 1DA5F180007
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 11:45:28 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UsTjtjAC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of devnull+topalemirfaruk1.gmail.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+topalemirfaruk1.gmail.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798890329;
	b=gChqYxlAKZ9GqsxRbiHilsaw/ZoJTEqT0DbCZHu+RY40CtcG5kkzytUOJBXyoh7z6BGHFq
	IkY+Pn/lg7/CCF0t18MRVVfqVTVgvjHZvjYi33xtWxzwUUpM9mHzm1OZy9sZwSfHWKYkwQ
	SWDojkR069tz/cF0BQtLT9ViEMJOLfg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798890329;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=Zm7rjE1K2NNF0nuOShy/A32BDAkhLxu66LB2dXle7hk=;
	b=T+wW6JGnDZjRYgud3XxYLBIS5Lz5v1FtxUUggGXR5m/bt0UQvd256kJjzuSbEFRITReoWJ
	cOGzkxHwsLrkmFKvchbGcYvjjk3ijh61HalWLovZiiuPErmBWHlZSLtHC3KYHMmmR5atY8
	IfalM162CYP8+/5zfOewt8A8Dd487iw=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UsTjtjAC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of devnull+topalemirfaruk1.gmail.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+topalemirfaruk1.gmail.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4010D412F2;
	Sat,  2 Jan 2027 11:45:28 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798890328;
	b=XoAGHblTM9fr60obVv4IhhImJMIyAz/rxORvQhOhnVio1QceYyu1U5IC5RYyej7zUKZI
	 OUAQAuG+3O9fzKvkenuyxuDKDgfDeUPg8AKk5GN8MRniJINeoIkxqwBtf9liboX6mzZhx
	 0R521/u2vo6YGfiV18vOL0Dib1g3zt7GEogORv0CPDZyI83F9hrv1yqLWJwSHOrS2edQX
	 cBLn4myViEhYmNrJLjcERSRjXXBUHxMan9Qzd6I8ssFF3eMpvQlVjZSUF7JC3Qem34OnQ
	 zgsY0d8+R93xcnPcmatHmsaubyN82B0U6mcxsd3l4ekeqiOCAVZDOTAHrTs4/s6C9zQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798890328;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Zm7rjE1K2NNF0nuOShy/A32BDAkhLxu66LB2dXle7hk=;
	b=na1uaZWgs/9v1eUxRtxUszb9elEa33b1bolO1cBPbbJuemboRe0IzvxmIa4VWYwb9W66
	 KRM63+OFi0S6ax4T9Y8PKLXLvkxUWGAjPWcdxLff8dRjDpvl0GoylL5tVemM2nScBerdU
	 b0pVcNj4+kLeX/CjzaO0pNlOO2fJUoVU9v4dw9FknUZxyKYEqsifW4jtSUPHXFZYvi0gc
	 D6meeEUyPp6Z5SHr8O/coQJ0PEJEvOV1bS0zlRM3ooZNeiwyLYEx2VGEyoqDY9aU3uUb0
	 gCzjo7jGxpzjKuhjWcPxtrEaoNfpSwoWpK+DFuj1J1pp7EWIUUQKNHO7hn8TRXawcIQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A6B1F1F00A00;
	Sat,  2 Jan 2027 11:45:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798890328;
	bh=Zm7rjE1K2NNF0nuOShy/A32BDAkhLxu66LB2dXle7hk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=UsTjtjACF+125YvljZtZhni4hnDeg1smHk61D29GE363THBzNARrvoG9ThEPNI0OI
	 iH67GoQk0gCIaHvsrxS+pih3ZUQKrcKQZJAQ0ZAgndg1NMmtJTDWaJbBE3OQfGdYGk
	 2u+NLF1540VZPiM5WlMpmIieOt6JuGaAPIGyt9RJ6kzZgWMkhBq1M4610nJdc/6f6r
	 j7X0bXl69M4z3Lket3bD9zz3P82gnemYmx+pHf52GhHBYOmSYXcpbyDQd4dIe4VXos
	 fk5LN/OGwKwE5ZYbdNFCbgAUh2ybzqPzxBTPqOCbVDIksc7busOExsNihQf9k5bf0b
	 AePrcjxvnO1Lg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3A3E059562;
	Sat,  2 Jan 2027 11:45:27 +0000 (UTC)
From: Emir Faruk Topal via B4 Relay <devnull+topalemirfaruk1.gmail.com@kernel.org>
Subject: [PATCH v2 0/4] tools/mm/page_owner_sort: fix memory handling bugs
Date: Sat, 02 Jan 2027 14:45:26 +0300
Message-Id: <20270102-b4-page-owner-sort-fixes-v2-0-98ae62354c64@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFbjOGsC/42NSw6CMBCGr0K6dkynkNa48h6GRalTqBFKOogaw
 t0teAGX3/9cBFMKxOJcLCLRHDjEIYM6FMJ1dmgJwi2zUFIZiVJBU8FosxxfAyXgmCbw4U0MSN6
 g11iiViLXx0S7kdvX+sf8bO7kpm1vS3SBp5g++/eMW+6PmxlBQmMrb5w+Ga3KS9vb8Di62It6X
 dcvZUcFiNIAAAA=
X-Change-ID: 20270102-b4-page-owner-sort-fixes-1ef71f613162
To: vbabka@kernel.org, akpm@linux-foundation.org, hannes@cmpxchg.org, 
 david@kernel.org
Cc: caoyixuan2019@email.szu.edu.cn, linux-mm@kvack.org, audra@redhat.com, 
 topalemirfaruk1@gmail.com, ziy@nvidia.com, surenb@google.com, 
 mhocko@suse.com, brendan.jackman@linux.dev, liam@infradead.org, 
 rppt@kernel.org, aquini@redhat.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798890327; l=1202;
 i=topalemirfaruk1@gmail.com; s=20270102; h=from:subject:message-id;
 bh=ZVpYc7MjjtLI2szVDE4DQvwZ4E2+4RDN0QzOrneMgLc=;
 b=CPr3bYd4FEyV15O5COU9tH07ixPCNpIH39xJYIrY+0PTwwqBwKbtpJpuP7AiSS4lnKN9aY2O8
 8N6jIhlRvVJA4CWnDN9B1+pAlu7JW5CDEU5n6EnHq0xlORr3vilWBsa
X-Developer-Key: i=topalemirfaruk1@gmail.com; a=ed25519;
 pk=sJyGqxY2+7IhwfepHMbk+wkQRiIqWUk3jbsPfB4XWlc=
X-Endpoint-Received: by B4 Relay for topalemirfaruk1@gmail.com/20270102
 with auth_id=2091
X-Original-From: Emir Faruk Topal <topalemirfaruk1@gmail.com>
Reply-To: topalemirfaruk1@gmail.com
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 9p6s6ehibknm8no5sm347q8191j9r7wp
X-Rspamd-Queue-Id: 1DA5F180007
X-HE-Tag: 1798890328-202790
X-HE-Meta: U2FsdGVkX18HIOknBP8M/SRdNU5iW8EQhC25+JUOmvIltDnuZ5Q20xGKysNtguHN+9uBw/MT6p7By2tbKwF4YjCmHhLXry+JtXP9K0BDzIuvhVbrhcM95bZRrpu+KIcOxPktEygzV5t1ClcCAZMhnmjcxmXPM8QyeIKiJUxr+UbDSzGkTjudxd+Fv8iFAsp1Q4DpI+6+/9eknn2xJFCyWspdnxhAM0TccksczBsGk8toCkA9JzY4SSZ3IV5QT6QVRjr6rKiJDAszKFqX8LiLqM6ZWkKMt7g+vyVGTgd3+jQ5Ya5wjG+qMxlCV3bMfOTLsLJSul2Brv5u0lt6pKUWgnDFWq8AdC356jehFgovpJ05H01N0fF2rimb9EGO/tlu0Mf40xPDj5XMd9cvTdt+WH8fwaVYTD3fBONjp81sskZ5JmKVu6Vu9IuKTbh6pFC4K9PX9jMffR+3xQJjWuMpA0/E5IZibEdz6IBdt13eW0Xm11szCXGBEqV1lv/MS9+KuAnstUtSlTeTdLkmy9wuXyeJ9MJV1PWLgb0FoFCdYqLxfRgaeU0cl1Xs6DABlRqhr+cn1CPg8x3bAa3hWdNdyE8KMPwr3kCrmWf2YYIK8dXreFgkDBSFbFRwVc72kSWDOlN9XJwZa2+gMh305O4ZnRfLuu847SgSTNWT56XH7fOjWLLQhPEVKB6c1jqNoZF2P31ZDVJdfpxXkFlwMelQMVgBuYcQ2WjWeHF/wE9jNIUxxaN/xa2li9LGnyNcKpTlEr5bLrMEK3AMcG91z81e+M7NaeNu0SKqKk17YVT0y/oP0uZtD9RYVj2AdviSGzzJMR6VzoPLaw74DMXb0KQfmeFTl5HPR2V9EL9ruUodmEDodSFZpZLULBRCjmrAq7eNa42IyPhIQiNSZ+1YB9sOjFW2mjvqNU9egssOywaYRddTPMK4niplREfIKWhn5F+rDRcmU0GkufC2ogqSJw5
 J66GiB5S
 oL+HgKjsfvw/Tnep8eVNRFyzcCod7Y/qjGrZjMMZvbzsRhHi6vwqOnGxmJLnQcFQWkXnBEkh78m47Gq3AdV7gzcGUOPRNR/xChjoycjv4luqfOJL7nP0rm+bdaPiFXQ0QYaotNpyzV0bofIFRMGd9dFMJBf8mpJdIhcP4iFx1Na1u5pHcK0vlX1NF/kTm4/Jg5mvd9ccBrkXPnNRWxC8QJerHH/KZj0Qlllp+s9+7u2IV/Sj0E3hOIXC5rsSwmUVejptOmfOKGFVm7zNq9x0/q6ikKFw1AOFw7oe/UFRWbWgbEvzHMFy5+uLaglLS9OyPLPkclqFMKfqGhzt/QybEACmHv+SMu4QuxVfJ0IVIe2MKjloDNUQnq4jLA3KYQbdTfUb9G8aqul8wgvKRlj38C8HaQ/gyzkWpE+KSKQfrFRcpyYdTg2w4FdJcGaUuhGiIcbzk8zASrBjlx7WrX7bSFw3GqIIsf3W4B1lUf69UKHbgdWKDGAjNiW0g+SJ+9Z8uUXWhirXTq0Ak5re8FIMN31tBW+/x5gRW+MELdD26qjX73DDAHpa+5oni+BK2Iwe7cH4NavkEclR/3H163JbYG4ageuZz8diQtMa4zwkW0daHMcDTUFD7ODeoI+8FFB8CDrEN1oUZUQ3mLNK77LxvaBOIkoag9HyccxtN9Wec34kWHCZL+1nOS/kI+ck3teDTqZJnVMBstwcLs5VzdGrDGRdxymHPSGy8uKegn35XsgA1KHX3obYnZDzvQJ/Qkwc+PA7ob8SQUN3dPjdHPicRX+ArdNHnun/tMyjNN7yj2WfUlVQ9AYtg9QtqTZiYRftHSJ/bsoejsmELY8M3FTJTthiYMTp5r6Qrvx0UJ57sFZEkMvxJscMHYUOSgQuCPOsPeRMUKWQsUeuDxNWBHzWlnHkIggWrrRz63S4xN2fDPu0pGPromfAr0rq0+lkEtaX7mpuC0BQXGBtOxz1MlwXBRCP8XeSB
 qY7BMYaX
 I1+Z2RCUix4Ifhsg9kYNowK0A3/VNmGbe1eLcfYr0l7BRjtY7A1j0ejvcfjSbEAbQCAsaWBl6kbzNbAZtgKbFrG6Jo6O1PUO0aFF0UCcAKDb/OSEX33SmpsAQ7SL6YVFuRQBflFkO4TLVd4fsJIDDGuKTyG022cqsW/3nR0Ud3A=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series contains four fixes for tools/mm/page_owner_sort.c found
with AddressSanitizer: an out-of-bounds read of non-terminated record
text, an overlapping copy when stripping timestamps, a read before the
start of a record in get_allocator(), and the use of stale or
uninitialized data from ext_buf.

Signed-off-by: Emir Faruk Topal <linuxgundem@protonmail.com>
---
Changes in v2:
- Update author and Signed-off-by email address; no code changes.
v1: https://lore.kernel.org/linux-mm/20270102-b4-page-owner-sort-fixes-v1-0-ba4f7c687623@gmail.com/

---
Emir Faruk Topal (4):
      tools/mm/page_owner_sort: NUL-terminate record text before remove_pattern()
      tools/mm/page_owner_sort: use memmove() to strip the timestamp
      tools/mm/page_owner_sort: avoid reading before the record in get_allocator()
      tools/mm/page_owner_sort: reset the PFN line before reading each record

 tools/mm/page_owner_sort.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)
---
base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
change-id: 20270102-b4-page-owner-sort-fixes-1ef71f613162

Best regards,
--  
Emir Faruk Topal <topalemirfaruk1@gmail.com>



