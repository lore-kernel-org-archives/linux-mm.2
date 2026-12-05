Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CF85B606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 00:57:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ox887vcW
Received: by kanga.kvack.org (Postfix)
	id 54B466B05B2; Fri,  4 Dec 2026 19:57:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4FC0A6B05B3; Fri,  4 Dec 2026 19:57:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3EB456B05B4; Fri,  4 Dec 2026 19:57:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1E1506B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 19:57:22 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id AF3441A053C
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 00:57:21 +0000 (UTC)
X-FDA: 85508115882.10.F195F06
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 300CA14000B
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 00:57:20 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ox887vcW;
	spf=pass (imf23.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796432240;
	b=Kw9Ae7uQfKtuHrRYfEz84mo8j8fxAJwWo+rMrYiMhOBb/SsKom4pIY/kFHAKpipAFMhEKZ
	tqxzHWA+K0U4LqBtYUqR2nGiHATdQeRBF9/ydvq3qnlFfzpazpyR/WUNYwTMc6Uz4MJRjB
	oP6of0QZrTTsq3HR+KE7b/VDDaFTPKU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796432240;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=IhtrnTiGQnODxmez5wzk5pu1ltqnCOjyIywK665zc/8=;
	b=L56T1fh3Ilx58byiM3FDzxr+NDAD244RqYrBMcPcgQ2Rx3kNR9QuMRfssiHoMIOsyxPQc1
	TjALTFByDR1l95QpFFo2x07ec5nGTRpVED4hJpJ+rLRn3IaZqYg+zk1jvB82Fgdolea9Yy
	oX0ZO4C//T6f+U3DgTECvhkQuRblkqQ=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ox887vcW;
	spf=pass (imf23.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A114F609A2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 00:57:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B46E1F0092B;
	Sat,  5 Dec 2026 00:57:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796432239;
	bh=IhtrnTiGQnODxmez5wzk5pu1ltqnCOjyIywK665zc/8=;
	h=From:To:Cc:Subject:Date;
	b=ox887vcWCrwuc98lQjPii7stlfunPkCtu3hcFnNd3LGc8uFh0HefVSxlJ4UnDcyx9
	 bhCw7mD3dk8oe2QKVJ3vwDF57ClW3WjolUgHvEg8v+kLFUzWMu/lZKkcMQPjdgVjxP
	 rv0+T1mDyAGAGFr4HyHZfx61Ug6K4sZWSTHQH74p2SdyWvu7XG/lSbPUuuIhCJjgqZ
	 56c+LuFHGfTbhsrqAYz5oqt2KsFKMIfsVxGnRcD8EdxeYtvhpxJayxYWbFTiSMPNiR
	 50jv8BKi0R7LhdbW2SkfISTOv7Uq6/82n2Y+pU5a/Y26/JwDyee/jmbGc2Tl3j4bx2
	 TUNPjaO7ZBC3g==
From: SJ Park <sj@kernel.org>
To: damon@lists.linux.dev
Cc: SJ Park <sj@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: DAMON Beer/Coffee/Tea chat reminder for the week of 2026-12-07
Date: Fri,  4 Dec 2026 16:57:06 -0800
Message-ID: <20261205005707.95416-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 300CA14000B
X-Rspam-User:
X-Stat-Signature: 9if4gmb474bo6wwn8wzebmk1upszw3hy
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796432240-6299
X-HE-Meta: U2FsdGVkX199R4tA090YRH7mwhTY4v9bQdctOur2E7WXS5NvY2bOAYEVYiennPU3WnGIXi21ayCp9AnJV0ddtIEeoIqeXJPsyKPRSBzpTSgcL4XagSPAX6UdHgVkHl+J3l8eyBO7JJ389A5qEbrBWFVQqVEmzBO4pkhJP93GoOpikNSb2cR//a5dZCWwwIsQd7WTU8qmoNAO/Ad/oMhbgEeoVHSRMPeosaZm8kM/UM67FMMaT67zTaDcXn9Q48BCoxAW9AAUeeUeO4E1csm2zrQ6XacIUk5CwEBrQryQVasTbk9wZ5ewt53fSLTiUiYaLBNwM3RxhI1vcV9I2jz5gqEsf8tM4Oen5LAW8jHPwBrd7WT7tEpg8C8EATtlu+7OMgszXM7phjok2mcGVu3hQkZPJu/TiMT9fYCT17F1/NxjMPlSAeWR10k2zVGRS4mi5HRfwyHVSMv1A9tI6w/08UC6DM4IEPRqv3V3dhOmPD8aHgDN13dfnU32JNojVW2AT/KJ9AV+Uhz19ZTlDGEEuDWpc34nn12dyvrkgODShvdA2o1mOZydjmzp6yM7ImYCMq9LMa3yRGvfWHtD1/XmbH9C89Hb85Nb0yVjYcQcJ5vQj5fnFFmRoBU4wbx22cugxluuBM66oQWDeF9QrGOK8fAf++6PSr1rvoyXJF++X+tNCSh6FhRJbwWv87O1Abv8vultpDppkVY/OP0fhQAzBtCEvUbSK/tU7Y9iSY1+fqs6MBp3dPrRuS95UhWJRBm5/HMyQ218I3CK7KCBdBRMt6CdCf8rzaI1BE9bdnJe+K62HY3LC2eJC1XDwBv7bpEzS/aAPLQXzt9JxYhUa4sf7LTEIOxBn8YRjwjz6Oxe3v4CXCVP6dmu+2DM9+/UiLAAIqEXdYs4EjO2ABR36w0Ia5fD9aDL3z3+UkW95YXMDLhz/KQaVoeVL7MXP28E3M4SAGyiQbjnqpG3nU1nHaN
 booBOo30
 qRUW8X9vOr7oMdac6BEgJoQ4GW6sR2+ehGzGjuajrLz0Q/jOaMKRbCOJKd5eqfTwHq3ikzMJXTJjANpaWuaIboVyW84NZUl3wGkObjRIocoj/LIDTRH/uEQq4It476GLn2JNwvx0hV0bkrnpabRKEltkwsost/7aipwp/WKxB15p61uxTfgAHZStIjRgpSePDqF6gsvPYet90Iglm/FjWoHJHAO/PR6ds57z2twKRNSsAeU1Ye0VopFwNrSS3kvmiCTQiN8ymMLfMXsz9zBD1PGKppqDmPfuP7N9KFu/+PtksM5wSI2pjPT8VmIl78V1ZgG1RhOGMglAgzo4p/wwo1YJcOuA6fpF63Gz3qzi77tDzNTWgagXwMGw19HN9nlzRGTKlylw3HZx8G0bSkca+VHmXaCxnq6vlcw3LLqEVLPptDxtYtyzEQ+63SpD8nZ0e37M4ynk3UnisZwOuPQaDUIewu4MJwy0te/XEARSmRW7Nk4Vz1sM/CqdcLz3OCGtfhIl9yy/vYGBjCGWTJurkx+PmYWJ42f5HXqaIGpNrfaBAj1ZakURXlNqJoiF78YGfQVvM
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
for the week of 2026-12-07.

As usual, we have two time slots for meetings in the week.  Next six time slots
are as below.

2026-12-07 (Mon) 18:00 PT (not yet reserved)
2026-12-08 (Tue) 09:30 PT (not yet reserved)
2026-12-21 (Mon) 18:00 PT (not yet reserved)
2026-12-22 (Tue) 09:30 PT (not yet reserved)
2027-01-04 (Mon) 18:00 PT (not yet reserved)
2027-01-05 (Tue) 09:30 PT (not yet reserved)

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

