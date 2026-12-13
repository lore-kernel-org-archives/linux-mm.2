Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53D1E606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 20:09:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=E3Hv+K3a
Received: by kanga.kvack.org (Postfix)
	id 615F76B00EF; Sun, 13 Dec 2026 15:09:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5C69C6B05B1; Sun, 13 Dec 2026 15:09:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4B5916B05B2; Sun, 13 Dec 2026 15:09:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 292146B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 15:09:39 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A2E1F16015B
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:09:38 +0000 (UTC)
X-FDA: 85540050036.11.E0777A9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 2D0F7140014
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:09:37 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=E3Hv+K3a;
	dmarc=none;
	spf=pass (imf26.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797192577;
	b=Q771gr6bSkaAd3UExn0P/3Q7iKP02HQ6kM6VbN4BHX++yckPkTzoYIZAP+QSbO9IbAgUi2
	Lp6RkCZRng4YIJ4JaJuTyHNCWc0YTiX9l0fEiQy+IpGdWzCCgh7Wp2mSy4OOtZx55AanCt
	rwDBJFr05LQeD+Ptd5JXzvQOJGjtM4s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797192577;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=1s33osIzEfbILj2fsGB7joTNUY2RpVvERjb1HphjhlU=;
	b=RdndbIAYH7N1KIkyR8+Rxpq7iabhHRCqENzcdjC6ysB7ANQP6OpgDqIZP1cvBkl4EQHaeT
	JhTHo331/PGsKv//os+e9o6lMeX7K8ICYiDFOj5BkwCyhAwwz/x0i+RwfswPLEKX5kBRkO
	s7HY6hMOCpp7bMyZE/2wwokpVNlUncU=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=E3Hv+K3a;
	dmarc=none;
	spf=pass (imf26.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 999FC601C8;
	Sun, 13 Dec 2026 20:09:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FB591F00936;
	Sun, 13 Dec 2026 20:09:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797192576;
	bh=1s33osIzEfbILj2fsGB7joTNUY2RpVvERjb1HphjhlU=;
	h=Date:To:Cc:From:Subject;
	b=E3Hv+K3aOP/2znrrPjLlU6QKzqVxCw5OusB8Yi6uvGzxYNbmACq1bt0emrTm3n0lx
	 zBxtduKWFB7QWksDYgoSbpPohtmYws7VQXGElsQbUw7pbRIhkQyIv3l4rRGH7sB9n0
	 luuykcSlZ9vUOfozmEDQpa/IzZNI0VygloZTVSgo=
Date: Sun, 13 Dec 2026 12:09:35 -0800
To: Mike Rapoport <rppt@kernel.org>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>,
 "Pavel V. Panteleev" <panteleev_p@mcst.ru>, Peter Xu <peterx@redhat.com>,
 David Hildenbrand <david@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Shuah Khan <shuah@kernel.org>,
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
From: Andrew Morton <akpm@linux-foundation.org>
Message-Id: <0fc41fa96449475ba93e5606298fa1a9.0@linux-foundation.org>
Subject: [PATCH 0/5] mm/userfaultfd: various fixes
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 2D0F7140014
X-Stat-Signature: r5of5z7ip5ywc8bnz37u9g847hb1iu94
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797192577-191868
X-HE-Meta: U2FsdGVkX1/IlvVhpKfqLjHgvlSEf5bQUL+0JGoPBKjwtya9MiLuURbU7sX5TMKMZG0w6kBmoG5QQGBFRPY9SvnOBqAizZWxjqfLcwpOH/fHlixTrGxqp0bDScZkKtuNnZPwZ+Gl33lfa/ahOKrv1vm836WiGjbFcY78HoYHu03zfe30NBYikrTkrg3tckdrgSIBzF/VbhV50IP1t6Pxdcz9jLmKGEExtMjo+UAnorG/4ghda/2CdOFdWXnKqbZZtx+Ort3uVW5XaZsMKXqK7QN9RxKaIZFtE8lZBRFxy8fmvjSThHvutBT31DF59gGSpdlI8ODL+Pc4OQdrxgF861fb7QvQCx0i2HNwj3Xc4N95WqkRhzg2u9aS/8TSPRcZf59gUTtVXPu29onjqNL0/mSWQzRD1CsT8Fkzl+iaYUyGpb5l+RB5dOYQhAfgP3Lv1rAWeISf0ghNDQTF0nCR9Sc+x0wOHIOjWL6sWUuOa1SLvBFOreEqAQFpg8BicDdsG9flV72KSjoWU1EeTJkPOdrS4j4TOvEU5ug0Sc5rjOD6mZA/6BY9I2V/pERsH7mo2ElbSjDfw039Rro/0HOdUkXYWF9nLV2Q4SH6F2+U8RqBDN4ro5x1KnjgemFRBwDRA8RP6R9mW5++UN5fQzLfHwz45a1rgoDEx1QI8XjbEjC8dsTOdZRRS4osJNRmpVurdM8BC7cPrt87psdl06USAx2ZNQF1xhoB5C++bZdkQS6CZ1FElfzJJzVeEUX8AVaIBJ/S5UpbxqHThA7RI6SKYP0hm+PKaBe3FiXSKp+xKp8MTaVDwuONoP/mEOWNZ8b3Y+j4hzXU9LPRzT7MtESqHgViqRswYUwf1pXRo4b5wucRvE8cDKShCa8HOUIL5+L4GcrI2z7/aMAfrlYLSAdHCw+6oZNAEtndNHvKrJvUdyl/vucXpNhJuNae+QRUlv8pd+zjEJr6g1SBC2CSfgK
 l2i/7bcV
 6gptG2SK959HDCXV9n7uO9PV4CMjrmPO1OLw2nJHlprbGyqd48k0Sl4HpkXPvEG6HGoMOAaoBsXT4/McTT7JLj7T7/uZEq7zpYok0utGXnmLdUzkRW77pxSSPjvCR6kGXmPzBSo3vL7P6TlzNq3P7l7XWPtZMdZA9hzmbgRWKEXJ9j84TO9oNhzTKoLc/iszJtOyNIwN6JqHVV2R7il1f116QrWiH4WBal2LuTtb5GRytWP3X2KjGkiZIB0FaSqowmriXrCeZNYCIvPddpeWb52KVWKZMv4hdHH5Z+aX7DHM5aXGVsmcTn/ng0E6B2ofzFHyyvaWyVbguS1pS7h3Xbc/amdsvXxWVJ0h4Vo0rXikPiBHHSuLW+7k1Iu6l43o/rpkJKCxMWIrw6pKX60h0Qe9TafFJDW1js1Vns4Sn8ZPNr9w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

A fix for a race which Pavel reported plus fixes for three issues I
encountered while working on that.

Two of the races were demonstrated on regular mainline code; the third
race is so tight I could only demonstrate it by adding a race-widening
delay.

Fixes 1-3 are minor and aren't securiy-affecting.  Patch #5 is probably
less minor - we aren't doing what the manpage says we do.

1: Fix race in the WP fault re-check against UFFDIO_WRITEPROTECT unprotect
2: Don't sleep on a WP fault whose page was zapped and then unprotected
3: The same as 2: for RWP faults
4: Add a selftest for 5:
5: Let UFFDIO_ZEROPAGE fill a uffd-wp marker rather than fail with -EEXIST

Andrew Morton (5):
  userfaultfd: fix lost wakeup after UFFDIO_WRITEPROTECT unprotect
  userfaultfd: don't wait on a missing entry for a write-protect fault
  userfaultfd: don't wait on a missing entry for an RWP fault
  selftests/mm: test UFFDIO_ZEROPAGE on a uffd-wp marker
  userfaultfd: let UFFDIO_ZEROPAGE fill a uffd-wp marker

 mm/userfaultfd.c | 50 ++++++++++++++++++++++++++++++++------------------
 tools/testing/selftests/mm/uffd-unit-tests.c | 52 ++++++++++++++++++++++++
 2 files changed, 84 insertions(+), 18 deletions(-)

