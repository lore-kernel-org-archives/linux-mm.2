Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F1AB606A327
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 16:25:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LzZtWnWT
Received: by kanga.kvack.org (Postfix)
	id A04786B05B0; Sun, 29 Nov 2026 11:25:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B4986B05B1; Sun, 29 Nov 2026 11:25:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8CDA36B05B2; Sun, 29 Nov 2026 11:25:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 6B5126B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 11:25:18 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id DB54212087B
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 16:25:16 +0000 (UTC)
X-FDA: 85488681432.05.5AB11AC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 3BEB340003
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 16:25:15 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LzZtWnWT;
	spf=pass (imf01.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795969515;
	b=qplnya1q/SJJfTgihOQ1qZbFt90RacjlqKXakVY7KXU6CEq6zjMBVzoIwRVM3OXY6NR6iU
	Y9bVTF3jyk1tN1AztCpfnf17clJd8K3Dcn5RB+MAuQ2a5VVfsRfdr0qooA+r74wPPGs40e
	hmkK0j5BCKrQRiyICEGNDmHmAXsYuyo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795969515;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=HTA2BqdlOHOt8YWmdHWvmnaVMIN6yx3skdS/3iUcjrM=;
	b=3pXK5Tddzz1ak5jd8hru/f0C3/nwgvMIQnD4fzrbz332s5yLKepwydLsanlBBN5MRUkmTq
	N9HS9EQ6Zr12Nyz6U+HrK8bK8j9Hddu5Hbpjgjo/v3UbHYReZ12KRgAB0j4C4kLNOzTHyz
	JIFCLhfni6kjs7N7MxQStVb9kPGibj0=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LzZtWnWT;
	spf=pass (imf01.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AC9AA6147B;
	Sun, 29 Nov 2026 16:25:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E83871F00897;
	Sun, 29 Nov 2026 16:25:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795969514;
	bh=HTA2BqdlOHOt8YWmdHWvmnaVMIN6yx3skdS/3iUcjrM=;
	h=From:Subject:Date:To:Cc;
	b=LzZtWnWTZCTyE4LVOsY4Jq9TKPw67PSMfWA8Lgshv0gS6y1RFet/zHwBqXqU9d0uF
	 2DPgvo82Bj45tkq1VCMLTQzH59nEuhQzy6gl6GXPx/vcEogZ1ARW87H7ypha5KeA3M
	 4VDt9/hwB53vPNJlsXumUbegOCzKaedU1w/RyHYcaxwt9LRcYequpCjtoCWb23fDMN
	 ELyxcH7qS8Kk/1XmHqVSQVq2dqwrq8O5LSk4w9u6elKomSvAP/bhkIxmZWdNJ2etIt
	 gR4+FVtIM3xpI5bEslJiJE5wczFxk/xnqv5EV15dpCfzmatf3hUZ502z9w7AzlVjKx
	 EO4Z0JYYPFS0A==
From: Mike Rapoport <rppt@kernel.org>
Subject: [PATCH 0/2] mm/userfaultfd: fixes for unmap and fork events
Date: Sun, 29 Nov 2026 18:25:06 +0200
Message-Id: <20261129-fixes-uffd-fork-acct-v1-0-f39cc449d92c@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QrCMAxFf2Xk2eBadDB/RXxos3SLYivJJsLYv
 9vp47mcc1cwVmGDS7OC8ltMSq7gDg3QFPLIKENl8K3vnPM9Jvmw4ZLSgKnoAwPRjF3sT4FiG8m
 foaYv5Z9Xy+vtz7bEO9O8f+1GDMYYNWSa9qmojJKPz2AzK2zbF0SiC5mYAAAA
X-Change-ID: 20261129-fixes-uffd-fork-acct-6b94acb0bc25
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>
Cc: Chris Mason <mason@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, linux-mm@kvack.org
X-Mailer: b4 0.16.1-dev
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 3BEB340003
X-Stat-Signature: b4euyki79eppimw3uqjkcjos4xix4ha3
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795969515-391191
X-HE-Meta: U2FsdGVkX1+Fzrl7iV/UW6H3YVL7loNAOzAiXcGN27RSDMUlwXTGrQ/v3MPgkC368mnB+FdScFEOC+d2xowYfdAU1WBLYfhFzVh8fOVZ5L+Qbi5YwOEQpTntEhvMcGe3+mQkKgbYjv0ZWHseae7aC4PQitvUrUG5/fe+wfYkoCSi9ZaxM7LpOPYJrOv+fTaZ3s/vi02jynr1cYhbh0/iieNiN8fFkg6p55pQYVuWWqY6sEQoQroLtr7PkWLlN2gqjWbm2iOFIbbUXDZHLIqaqGRFDSMJQGiVh8DcL5F1wD2QGpn/8MluyQUBhdC1mQqneOjEYkUHu2UTxNE4ywcuL3vLXe0t2IVc9RFs+5O9mF6sSKNfLFemS6A/s28OrebpwHjyp3OfN4/OQzynHOhtlJYTFS04wkI6wRu56EZa8NT45niGxXXePWVDohr8smKJp+usp0+ms5UzaBVbewrEEDOzqFqn0Z+KqfBZuHpFwr7GSmNIM+dQ232DOTt9WjzhTaFPUnvuHYclRUFHbFkYDsYekPI+R9IHvskIJRQxoXjPeZ3r3qujsddgpFzBzrk3NRKc22801/gjr/605+XYlcTGdBX4vVhsu23rR1awnXOm8eeK5XeWZ7tcqJqbuoo+6lRvC+/ziA5sbWsIvLwv/OLe8gxL8iXz01cDObBq/q2taclowVaoaxNEqHgalKgaMx4s4qCJuz6c8DJR4wGnK11lU/kOrY/eY11iU2wUnGNjLaVyPbFEJlCPUWV4kGfnpw6sWEZGY9jUUxeNdLLFNTRl05+cZQ4P1Tabs0xmaO7ilvqSpuzyQz7SWDcFpfjZf0zSC7MPxO18CeRvE+qBsaYPMtRcCH30p8fv5sUqtqWOVDJecmUxhBeYczWOj3yS8lS6VxH2OwrgYjqdhGneIucEEWe3zrhgJatNuEVImcIyzvQwoLuOQ8mu5CELRkqISferPiAxL+QwndR8lpS
 TvEp3FBi
 xu1v4hIfLYN6KTkwyoOAdS2IjRZKrJ5X+yboD8es+ncuzkkscgQEhKZBlwmCe4IKL3S+8hxjo5/8NPWM5plby39VYR324tLvM8K66EtcDpadRYL5Ki8CAqr/V/cv/8R0W18lRB8gkUBgSAGYQrq3lhCwnOUALajbQWEjCdhKdxFb52ucGryNN7vNfcArdNwscYnWabyu1XcfZD/GScsKocKXsFRdJD+NKjgu6q1s0czMxwAlddal0CmUY/Ap0CB5zQRDhe7jmdR7zJFhy420LvwJD24Xw/sdcVsQuX3PZFn9wWJpf/xzrxDcu6kgjfxVHExne/RXeUka5iqfiM9GF+bUdVo+SFkglnghPAC+3CuAu+LippqIaluT70rv1P9oyn2ymTsH6h9sAdM7RVykKuQ2/Fz0adayAxQm7w38X0Md9v1yWqVztqaRApZ3EKEtSawtZ/KrgUHaU3t2PVIjvY8dT0A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These are two small fixes for userfaultfd events.

The first patch charges the memory allocated for unmap events to a memory
cgroup, so that these events can't be abused to bypass memcg memory limits.

The second patch fixes a purely theoretical deadlock in the handling of
fork events. So many unlikely things have to happen at the same time that
it's hard to imagine anybody hitting it in real life, but it's easy to fix.

---
Chris Mason (2):
      mm/userfaultfd: account memory allocated for unmap events
      mm/userfaultfd: drop fork context reference outside event_wqh.lock

 mm/userfaultfd.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)
---
base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
change-id: 20261129-fixes-uffd-fork-acct-6b94acb0bc25

--
Sincerely yours,
Mike.


