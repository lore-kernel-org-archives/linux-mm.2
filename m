Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6CF7C606A699
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 17:04:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMlWpnkw
Received: by kanga.kvack.org (Postfix)
	id 26F486B05B1; Thu, 17 Dec 2026 12:04:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 21E1A6B05B2; Thu, 17 Dec 2026 12:04:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1341C6B05B4; Thu, 17 Dec 2026 12:04:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DECEB6B05B1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:04:55 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 5BCAD1403A8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:04:55 +0000 (UTC)
X-FDA: 85554099750.15.0DC38E3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id D0EAA1C0020
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:04:53 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZMlWpnkw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797527093;
	b=I7sVWC0A11RsESv3ugX/BZqGf5cRHqXV0X3hZoiRbpvX/UFJ27wVjkgwhdVNAIfCTPb+zW
	lLnSPHorgvGy3X4rIjUqvDhluaT5jReeEP+Wp4cw/NBew5ICh++UXdxA8pBMGinp6S9VG3
	u2cCRsy1RO72Ty7HfvcfPv73Im8BZdQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797527093;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=LEEYwS6EiHkVasS3Jse4brsIZXKpT9+7EkvlzLy+238=;
	b=2/0uA/EIY+BH0DcHxkN9Hm89TR/DE2As/ib85UfQV+H2GjhxLVewFKiL7uTvpfrp2HjamC
	2juxRdISkh/Nk2A/ph6tX4LWu4GMU8XPcuGhFxMx5EEX4RbAdjx/Fse52dqYP1ayHNfO0A
	Bn5uHTXAY8jvJGSX+XuYblnnSpAOhRo=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZMlWpnkw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5804A6290A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:04:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4F621F000D9;
	Thu, 17 Dec 2026 17:04:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797527093;
	bh=LEEYwS6EiHkVasS3Jse4brsIZXKpT9+7EkvlzLy+238=;
	h=From:To:Cc:Subject:Date;
	b=ZMlWpnkwxFGXYVuR6IipNyLUpDqAUF+7X/GDTBqaujkzHrhVNg7ckwklBQcQKEWKF
	 3nUOO9W3J4ZSkMqj1Zp3uZPXSbe1o7HqO30P6j3ZP1DWLmi0helg4OJK/BfTXJHtuQ
	 iHNNPAgIY+4afyRGKHnAI6qqamgj7W541UUseNn0vd1mI1lQcImXUg8q3hUxO45nA+
	 Cc5p7vdsPooFA4x/jK7UahINsssMNUczru/F0shrvOUHbl8J2v9QPAZfsbzUUibqai
	 oQWk2DgrckdqnOUnQ2g7C4XGFG8894LH9D4bRTraaC8j+97h3Y54prCSw0VafpMWBa
	 qWVRXeSaVqvBg==
From: SJ Park <sj@kernel.org>
To: damon@lists.linux.dev
Cc: SJ Park <sj@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: DAMON Beer/Coffee/Tea chat reminder for the week of 2026-12-21
Date: Thu, 17 Dec 2026 09:04:40 -0800
Message-ID: <20261217170440.178298-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: sfuu6444hnhrwhwjirkn6kkaio7c145n
X-Rspamd-Queue-Id: D0EAA1C0020
X-HE-Tag: 1797527093-467351
X-HE-Meta: U2FsdGVkX1/dGLPIYvSL5t+bL91Rq0qbMX2koQXyFGfw22+ONODjrqVE8AcI6WPDx/oa6u6Ebbo5azBmmBXB7sWhmvVAw2qwms+H9RL6TrVpBGJwERNXOg8Lbkkm/7DmRrbUfe9bqzUchUDpZguh+Rx/k7iNljrTsb1SpVY1ZKfVHg1Q7PJvt9u4alXYVlSLayYmL9MlrAYyQxDyHfeCn/V7I+KDgjyPpSeUlkDyPqfW/ivLbwLWpVS6+YCDGtfex0vVaav+BEXywt4gQi/FRNbVuJ5ZgZbDqJHc6cI1L1kW16QADMLJF9WhH3SRaX3w7t4NwlemIUpW10oeGawDEr+NVk26feD2OLvblCn5HMSKqJ2csCVW5p9/2VBjIC3rZ7LndoShWKdE8AiJmk7P7QtHL+xVlxxQR13rBIB+LuIrpdKobempOtgVl/gR4eI/0rkigHog7WDBMFkbl8Zy6I9gZsejJ6QFy9309i2samVl/JNXqO5J6+LueLs/YOqI8usvKMxXsZBda6eT3wFbeFJgQx3Te8POiIyeuZU/eGkAmeCgmIeJanUYjcUrbh74zUBevxVeNUMYYvR6kCqdjM3rTlEubEfrzYyVnWIXR7+d2/oLjLaFwGPzwjKaoXxvy/ry/lfTc/a7GpAjPaODYBFYBuln4J1cfZCSbs5Tp+6UAknMSQqwSIEg6G8qJ+LWJlWkNlaElO2x10WOaQGL7x1sLHp5IEkdgyXE37rmnJsfnBL311Ky1pbz/tOS39gTtSQDNERnqms9WyFSQcfAfWTbdxzWCxNXv1mZXSHwQS87BM9z6cS7XBKQynDozKxHOOXi/pI1cjOf9qcnJiBIJRt7oqAWj/5WI/APKOAO6XyUiv7jmNIgkDZy0jcXl5GjsqW5BLbZk2Xry7PqecYSXezBBgTHqn+NzVzWEve6lJrT++eg0TkLp2Hd5XJkEo6k7RLDSe7gl9ymJWrdR7i
 jj0FeH3j
 PQJBC0hsChutsxmYj5y8bFr5yTeUgb5MkiVyw+jyn6twbfbyYaR+J/57Kws9l1t0JQvU26AHyTn64OzFkSP+WCA6d8u+z3J6LZ0LEpNLOf9+BXG2EqW+vYNVlQKRKQB0Ag3/RW1lpXcMiZLdR35qJYrJfjvAtBl/kySA4IjB7S9SW5SdmNmf0Yp71n+gK4UAdinZc5OWPDQ+ZWOcUuokddAsQ+S0//hz6zt31B4hWp6AQcYBRxDUt4/vmXnf5b6Cdy39FqWsgJXr7j0bIEDzrK/v7HnRgYm5uiNnV/yer8pJ2veBmI5WL71JxTof0NX/31wZYVNUrsR2TrV3IzgSlBqOXvKpkS7ZLaEmsY3GXEw6cmxmqdIWcOHOzqdKcrZ8bXCnpnUd2uRE9Ka83RJ6GencxoowdYOeYaJDGHl/yVQhTABVHHbnVkaniWR1HuMC1boDFh5SrXOFl7j+2bPGi7lTkvDEwMPGwlLmdSCg0URgjD6JQ7NxW3vKz3rFyNPYDKZgVRuSiemO0x4e/Kk2VtT9UJhEuJtL9NvXKVJi6OSRN7+XFcIp+X9Yop0K25aoorHkj
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,


This is yet another reminder of upcoming DAMON Beer/Coffee/Tea chats
(https://docs.google.com/document/d/1v43Kcj3ly4CYqmAkMaZzLiM2GEnWfgdGbZAH3mi2vpM/edit?usp=sharing)
for the week of 2026-12-21.

As usual, we have two time slots for meetings in the week.  Next six time slots
are as below.

2026-12-21 (Mon) 18:00 PT (not yet reserved)
2026-12-22 (Tue) 09:30 PT (not yet reserved)
2027-01-04 (Mon) 18:00 PT (not yet reserved)
2027-01-05 (Tue) 09:30 PT (not yet reserved)
2027-01-18 (Mon) 18:00 PT (not yet reserved)
2027-01-19 (Tue) 09:30 PT (not yet reserved)

Please reach out to me (sj@kernel.org or whatever) to reserve the
not-yet-reserved time slots for your topics.  The reservation is made in a
First-Come First-Served way, and I will send a Google Meet link to
reservation-confirmed attendees.

Please note that other time slots are also available on demands.

Shared Calendar
---------------

You can get the schedule via this shared Google Calendar:
https://calendar.google.com/calendar/u/0?cid=ZDIwOTA4YTMxNjc2MDQ3NTIyMmUzYTM5ZmQyM2U4NDA0ZGIwZjBiYmJlZGQxNDM0MmY4ZTRjOTE0NjdhZDRiY0Bncm91cC5jYWxlbmRhci5nb29nbGUuY29t


Thanks,
SJ

