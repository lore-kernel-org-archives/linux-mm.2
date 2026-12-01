Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ECDFB606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 03:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DaUE/zb0
Received: by kanga.kvack.org (Postfix)
	id C43A76B05E8; Mon, 30 Nov 2026 22:27:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BF54D6B05EA; Mon, 30 Nov 2026 22:27:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AE2CE6B05EC; Mon, 30 Nov 2026 22:27:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 64DED6B05E8
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:27:12 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 08087A0D5B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:27:11 +0000 (UTC)
X-FDA: 85493978262.10.3A9E0CD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 7BC94100006
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:27:09 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="DaUE/zb0";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796095629;
	b=H29C8mubT37qWfHtd8tgucBmNqkGYz72HfQNiaYWONzQH3ewcJY2kq9x+n1oeTwOAlygvv
	VYSAz4oTULmPLCkQ+K9aSMSMfDQ3mSbWHWdwU7kQMWE3K/gwYHbW2zGncnQRYG0wiEACj3
	LTXaz60XVM56ivV5AKPr6kLJtOkI1ls=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796095629;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=RV5lFcxufgaNir20RuNGyyypblB3uzhOWRU2SoO7Xwc=;
	b=oneS+fIAUufHpSk65RcIvIgoUjh8i9gRaZ3aqB07C3eLPZNouvCCiPMZ69YNEEC1N2B+fW
	3U6w6mp2GtS5ZhDjCcaAE01DR0qvibv0aOcW48p6N5f2g/xTUsRoTMXwED90a6D9AX1dnx
	Bk7j61KGMq93QyeZ+A8AoBwNEqi01bI=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="DaUE/zb0";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0A79F61CDE;
	Tue,  1 Dec 2026 03:27:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 942161F000C1;
	Tue,  1 Dec 2026 03:27:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796095628;
	bh=RV5lFcxufgaNir20RuNGyyypblB3uzhOWRU2SoO7Xwc=;
	h=From:To:Cc:Subject:Date;
	b=DaUE/zb0MCbAAwtDxc/CW2FWNeVfyaiw2jpFFd+LFczBAFNPxH3Kelp3AxpY0LPVc
	 z8iNUmzl2AwZcBQCFUh5O4SGjKcPRjAwol691fTxH66J3vukbB7nlH289C3bEtHRHS
	 vgSxfrUG1sbVibA/e/qpEg6lov1VGSBxgnL7ypdMnIbwS7wEbIB1I1GKtWqaX57PL7
	 H4UDiN2pd25k6WdtChhLBlqtTnz7r4TuaedE5LbBFQKMktEPmRxf1N0DtpoTFfXVs1
	 aHkKuu4qdXpdrGaRpriwepLQyPT0FyKQmOHmOPidqGd/ZThI1awus+hIyozobV5VNC
	 XAHhiaztNiO5w==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH v2 0/2] mm/damon: improve DAMOS quota region prioritization in attr-only mode
Date: Mon, 30 Nov 2026 19:26:51 -0800
Message-ID: <20261201032655.123822-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 7BC94100006
X-Stat-Signature: yfdcpt668wpb6fw9jzs5zytmbdwxdrna
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796095629-891389
X-HE-Meta: U2FsdGVkX1+rqWrYbUp5ltrw0TVevjO3ORCWIc0+6x/HdujAgi28rO6vi9IQxL1J8hzK4UdLKOyeDx8NLwJSj5qIEw4Hvhwvixbiq/u+dKXl+EcX0u15MLGBkGY50FUMfuQeDhGnTFXat4/ILrhYlEKOO+gPOssKCESj6ll/QX639Yr/xQEe+ECXqNtgNVs9V/Aj8l/hr0XB9v2qmWcUvG5wunNcz+pCxvrhN4R3NE9Pc1FpmwJCrpGuvZMlC7FlTX7xxqyPNY6+xAxj/p4OeppSD5eMcq5kgWpLm4O1yubGm743d9a0q5DER/2667pc9yAOqxN9rszh3l+NxrsA28HM8B30HRtUndnQtgAJHIRZGyPN0Y/hFN7HDdcMejbc+2AnAZjxNWMhd6SAiSLREBgs/6x2A+3FxnxaHz72wqOliO0NaB3oiVpRdDspa+ogDeFLeAJt1k+TTTuiLvV9JamIp8tC+EvSaEqKE6VnopZonhoWLGk37NLBi5Al12aLobZg843zhbGAcqeMWLVUSQ1t2nYO4sdh4N+q3z1jtYQBaSrusIyT+9nvlRxERcqKcI61tlzD9N6J712uPmScZ6GQzvaoUNE+Wnyr+1nuTHSjwDsaIOCWG6K4nhWu7EAVQulSDPtIIx0uzORMBim3tidS7NhaXEY0Zvo0fJsTTBR2hZrZK8WyNLZKJ/RvbBnUNdIKp5cQzxDQkvn/LgrlSB+ueWWg4SHWrDp9NZETAiNNQ0P4cwfFU4SsXfVBAQxgjdUCCu7Y82gxQBXBQOtmjvppAHqaBkOfUfKYEKw3ud/nS3Zii/QgKx4/8TlOW46cbf1hpWl9DloaTcxar5Px61mA2CFNqSPlaNt7GhD71Lyr1VM2SODsi3T7tmgxl7ZTajxthh1E8IB7rm+fmKWSFGauCLN2NKEqzlAZPWOwdCL9PY2ld8ldbGO1e4GvS2IZjYuCgXNtViSMOF8MfOX
 MooxWAZS
 g+2npWHW5WcUgArt1Azp4wFbISouv8ycRcsNTFKP6uvbFh586KWwESAKOzMIJPQGFL+JAVmv86XIS1vy5LGn1JfsIpx/y6yVJ0TeH+GnhnpweF2aSDlA0ghJRIS2tv+J4/Ur7YbJ1dZ3sOz4k+3SvauWMw1U8h2aqNGYHfgBUQktZrwLjX5FCc2F0eKkvMkayxzbFMG7RqecdB3BJCQr/kjdPj0tlgIuoHAuWCOP09LdlHq0f/oOVEshVnTFIzXO5UF3jrlAnC3ELdnvOul7E56ZT2ioYb2uQpG6912iOS8FPk/BfRFULNgYGBqhOMo1NeuQmrmqhLd1eHzXk1hZjDOy9CT7NyFgGaLwongVtU01Ug3akRO2E610OoFo16pWhLfkThPC4yDeVj7S+i2s5bYi8BcnKFlT9uBvqSfojTy3qa1BEDxZd26s1Y818hsMkkYOMZQ86rKUezdQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DAMOS quota's region prioritization is not aware of the data attributes
only monitoring mode.  As a result, it becomes useless in the mode.
Improve it to be aware of it and use the attributes monitoring results.

Introduce a core API function for knowing if it is in the mode, via
patch 1.  Update the prioritization score calculation to use the
attributes monitoring results in the mode, via patch 2.

Changes from RFC
- RFC: https://lore.kernel.org/20261130001530.173703-1-sj@kernel.org
- Scale freq_subscore denominator for the probe weights.

SJ Park (2):
  mm/damon/core: expose damon_has_probe_weights()
  mm/damon/ops-common: use probe hits weighted sum for hotness

 include/linux/damon.h |  1 +
 mm/damon/core.c       |  2 +-
 mm/damon/ops-common.c | 23 ++++++++++++++++++++---
 3 files changed, 22 insertions(+), 4 deletions(-)


base-commit: 0bbbdf85abf48b019cb8dd7a6e87f0a8995fdcd2
-- 
2.47.3

