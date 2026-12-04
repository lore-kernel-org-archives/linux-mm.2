Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DA678606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 23:46:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fSrWnLov
Received: by kanga.kvack.org (Postfix)
	id E6DDF6B00EF; Fri,  4 Dec 2026 18:46:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DF7196B05B1; Fri,  4 Dec 2026 18:46:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CE7F36B05B2; Fri,  4 Dec 2026 18:46:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A5C206B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:46:47 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2AFB440317
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:46:47 +0000 (UTC)
X-FDA: 85507938054.27.71105BE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id A62A14000F
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:46:45 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fSrWnLov;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796428005;
	b=HBeivYTf8XQ9UpbPxyO0wN3MAxTbN2qneE74pO/7TEyN/+PA8zdr69ghq/GFc/z34/JtZ+
	qHbH9IG7JEPoPwbjmjKVlR4AroGxExnSi5xCoasqOJHd21CHqqVg/66L/0If91ljwtUbOf
	AeXT0VGQjGUBps8reud294s/p9s09lc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796428005;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=TnGeyffT1ixuWLHSHRVS8VIPasXWNlBYC3jyWL20sAk=;
	b=8iBVGvHipvqVei5NOcUprYNcm1nhxYJ7GCndQONQouh1x/50EVPx45OUU4USB0m/RkmpH7
	/m4T7B4KXIrnY77lZmCcn+mpr90sh47hk4vFlDQKFdZqLsKBsIjjI3pFZ4MHmGLJK3617e
	en8qTwdNQYrDDY3cQO3lG0TeWiIXnxc=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fSrWnLov;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2125D60D11;
	Fri,  4 Dec 2026 23:46:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 861E51F00A06;
	Fri,  4 Dec 2026 23:46:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796428004;
	bh=TnGeyffT1ixuWLHSHRVS8VIPasXWNlBYC3jyWL20sAk=;
	h=From:To:Cc:Subject:Date;
	b=fSrWnLovjy1xzdYhoR84AeNNs5L40OZiufNVMdZ8VRdeSTovbQpy4tkcrx1r4UMcI
	 GrtXnJqnIjLsKp3IlIF+0wUwKRnqbbUYnvO6jHkXxhtDEdJVms1ZM1srR7BIFdRRl0
	 qZjXlOHRTXdgD6IBx3L6hO3REvkVPMrNQf+fIkCjfFGn8edc8HpRaHSKrc1sd2/IQS
	 W9ZMuueWtnNOyj2irTMc8QwYtt8ru4P1lI9e7nhTCjeyitGdS/Cr3fG3s6nbrG7mSy
	 r0xdOr7m/yRgiBYvnO1Nk7qvU3UkKwvv+BDwmxdho9ycNO+T5ChJRGkwxXfSI/xbKx
	 H8emK7u0d+1dA==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	Brendan Higgins <brendan.higgins@linux.dev>,
	David Gow <davidgow@davidgow.net>,
	damon@lists.linux.dev,
	kunit-dev@googlegroups.com,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH v3 0/3] mm/damon: treat DAMOS core filters as a primary target selection method
Date: Fri,  4 Dec 2026 15:46:32 -0800
Message-ID: <20261204234637.93274-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: A62A14000F
X-Stat-Signature: so6azpka5j8y9uh1f8qymr7wurbxn1o8
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796428005-426969
X-HE-Meta: U2FsdGVkX1+CP2pPZwTsl09qqNDgYf6OrmaxOWcKiv1MDbNPP6QFiQe/XMpHg+90m+N4cIxlQI+cCvZqFWqwGBAU2wfzKR1FSG4b6xpGyT+IiM8YeB8CKh3hQtL95d1R25ylgcNtq3ArD6e4PcCkdYR+c4a8mR+RWos1DBA12I1h3L4jfLN/ckXXluBFBVbQyqYtkIhvSOv132Q8eAFGakVnUoGu6QjvNu55LCxvEhc0JbNir/FfYxX4XfZ1luciqelm6LRyKIW4y3dI+GcaCB50gnh9kcwQPTIioN2XYNVChsGR7Go7sMIaj5TIzE1UPSfCJkrMS9GOXYX0HryeQ8euwxjIpVmlve7pUCt3h1AE9JzxPgz95pBo3ccSsCQKqgS68OSzfwrehXHwSl+v9u6OL4LdLWZIoEkZ3tOGJ8XXHqqavdFIx69WsAB6Z/xCMy/Lv4fbXnl/Dj2ZZDy/M3X6XmjqpO0xj00WWVjFEwUShdGVjmzTHQlNkYydT0EVyHedOhitQNLRQovI4CaAPgVy4GhsOuKIeoOlvvMIisgQtOC454fnXnEjrpgym8gkKJao1EKV6waH2NpAy0vw2TeyAfFg86k8JqJaEpK4y3XWiMlnbY2W5xZTRt9A52yo10a+A+8FPi5CVDHmClkH7ElwpBpRKmtMLMMhIf19F+cPt25vUKWqqa/OjcTC0ycYacFOK1m5FCJfuo7ATd1/2A7rGpjAF0dqfFy3Puge3V2hy+Ze6S41GXL4J++vwUzjWnbVQF6rwZojx81RWyKJJ8wntAxFxPBvfikKSY1k/NO11qqplsBGKf04PGbKdY9Z0qAHExKe7PWUuyZ0OMZIaie5QEvka9eItskaJV6ZJKcwD/JsvNDtkgeaUqDNHp9pE5u3DqhtPk4faEsgEQ6XVmYsfCVJGTivl0oxvDCuAadSpEuZ0qkk+3X3hG2VAE//fM+MQBh6Jxfns6I5azz
 hX3P0kwT
 k5e48dPYtfILmijk9EEmzUiZTvH+cHjWpxtMI8zrxnSj6fkNmuh3q6XPzoFxpPd1UHacZx1f7E3BUwHLP0+q7Dnk5uGorrrnFWa5XeSY9te3s+qG2CS4a9FzBA+ryqDoir1BJBq4UyhLFwNaM+k32MPSbaPZnjv25CzS12nYtbjDN4nPM1eL/nLovpbWs20pJaJ9vOT2csFtIv1WlqjYdoCYPLO0HD9IR3V6AQTbjX4ynaSoTU94tesAfMbPaMTnYVq0ndwzUxVr2OOR78TUpEjmVTMA3nUQTWOp91+Wzb+htZT0+bd2+8LxuXGdxYroxCWombstwOJy0/hCu5k73/WUPLJFhkfgbMoIOda59CYTbWSvkFxlih4t3xL2LzQfgfYK0O6Eh8dC7CVmVzOieMtTIIuhwuwZsHcv7N5F/zYWqDZ7CYSj3G45OWnNGfITEvjHJ0ah/ulod7XE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DAMOS access pattern and core filters are treated as a primary and a
secondary target region selection method, respectively.  DAMOS target
regions are initially selected with the access pattern.  Later core
filters are applied additionally when needed, in the middle of lower
level operations.  DAMOS quota goal type eligible_mem_bp is ignoring the
core filters.

Core filters are effectively applied on all places that
damos_access_pattern is applied, except the eligible_mem_bp DAMOS quota
goal type handling.

Promote DAMOS core filters to a primary target selection method.  Use it
in the central high level place that the damos_access_pattern is
handled. Split out damos_access_pattern to a function and call it
directly from the eligible_mem_bp handling, to keep the old behavior.

Remove unit tests that were too duplicated and will fail after the
change, via patch 1.  Make the promotion via patch 2.  Clarify the
changed eligible_mem_bp behavior on the kernel-doc comment, via patch 3.

Changes from v2
- v2: https://lore.kernel.org/20261203150821.730276-1-sj@kernel.org
- Test damos_access_pattern before core filters.
- Remove redundant sz assignment in damos_apply_scheme().
- Fixup commit message about damos_valid_target() parameters change.
Changes from v1
- v1: https://lore.kernel.org/20261202151518.618069-1-sj@kernel.org
- Restore eligible_mem_bp behavior.
- Wordsmith commit message.
Changes from RFC v2
- RFC v2: https://lore.kernel.org/20261201145302.91868-1-sj@kernel.org
- Rebase to the latest mm-new.
- Drop RFC.
Changes from RFC
- RFC: https://lore.kernel.org/20261130152242.90137-1-sj@kernel.org
- Restore dasmos_test_apply_scheme_quota_sz().
- Rebase to the latest mm-new.

SJ Park (3):
  mm/damon/tests/core-kunit: drop apply_scheme()-internal filter tests
  mm/damon/core: apply damos core filter in __damos_valid_target()
  mm/damon/api: clarify node_eligible_mem_bp is access pattern-eligible

 include/linux/damon.h       |   5 +-
 mm/damon/core.c             |  31 +++---
 mm/damon/tests/core-kunit.h | 210 ------------------------------------
 3 files changed, 22 insertions(+), 224 deletions(-)


base-commit: d0d65ff2e433e741c23715e8359c4a248d432179
-- 
2.47.3

