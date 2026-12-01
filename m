Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF31B606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 03:27:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNzSNoXU
Received: by kanga.kvack.org (Postfix)
	id 96A0E6B05E7; Mon, 30 Nov 2026 22:27:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 898E86B05ED; Mon, 30 Nov 2026 22:27:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7876E6B05EA; Mon, 30 Nov 2026 22:27:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id ED5B66B05E6
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:27:11 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6F8A5160D41
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:27:11 +0000 (UTC)
X-FDA: 85493978262.15.F556DD9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id B5D874000B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:27:09 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LNzSNoXU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796095629;
	b=yhpmYmOQvJnMs9QuvIp0gXo4+YL8IL7V/F2R+23r2SemK1OdqqSzEJ33ntvGFbA+qssF+h
	U3oY9360wRtxbSOzX8W/t3EnrA+YEaw5HzqIPiouyYQbekL8I90uhkPUR61E15VWqHVuOG
	79OxR25gBu9TkNWcUnTe3kIej9e9wHE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796095629;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dFRqe6/y4lKPzzG6uSlMe5hxWYIY9yNbizwWEzHQ9Is=;
	b=uMyd4kji8Xeaf4kJUyQb0Jm6pC0Y2lH5MAkw0/yEJsSB9SPLmE8y2+oKUH3qSpzn3Q5yZw
	y5W3yAvXbEuoEKHKdddj/+0eKcIa6uK7pFY/83Yg/Svf8/FrDHI8HznP90UGG4MkxpIlgz
	bLoVuT5sknCMfvpWsfElLcrWY8Oei1I=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LNzSNoXU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 51C4361FF8;
	Tue,  1 Dec 2026 03:27:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCE9A1F00893;
	Tue,  1 Dec 2026 03:27:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796095629;
	bh=dFRqe6/y4lKPzzG6uSlMe5hxWYIY9yNbizwWEzHQ9Is=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LNzSNoXUl7qdZ4AXP6GWTLkjiUDO6tAN8yEvM0YRHg8BpnzCYVAHQdhIpfg5Tld1t
	 O5BlQea5BUm/9CfTwvFxtzc7Wq+Xuj02P5dS4JFnmXeXiaekIq8Z1IAdEZX2nMTLSh
	 U3IRgo9j06QC6rRwwxdxN6PCXuPbqjnpFdteAnP6XVI59KSlfrjEB92k+7VGvZP1nG
	 ZuM9eIO7QcU2O2TbTqR5vq+jSdeJWBHp4xw2pcw4pzCooBa1bwEvbyWPLWdy59KrZu
	 ahfr2MLyzCLhJltlA1HLhHrIPNUy6RqHM/51recW0ONpM2YRtSEN08LJprM0AM+uNQ
	 mFrSZ1OX5/nyw==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH v2 1/2] mm/damon/core: expose damon_has_probe_weights()
Date: Mon, 30 Nov 2026 19:26:52 -0800
Message-ID: <20261201032655.123822-2-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201032655.123822-1-sj@kernel.org>
References: <20261201032655.123822-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: B5D874000B
X-Stat-Signature: qcx5fkxja7tqum8nywt5ehqq4pkneidq
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796095629-607274
X-HE-Meta: U2FsdGVkX18nG8Y6TxjRAUJf+iWBggUH/rCVE56brhCDvsnb6mGicrP+52mMyfjdlS88ev+1E2IoG+EfpQ2C+cXKpTw3vrQy7r7VpvFV8tV71Azfaq4ofelu5r7PCmXeMPAicVKw6KX8HjrxkzgVZ9sMJAFhIBtjDcE/8QcNyKYWAwlc5vuMkfDYT3cunlO7IJBpk2kmCCGLGj9RtLfpzYYzphlj/7VPFbOkveLNTOJbAOMAt1gS9m9kX2PUUaQw+4iUnEocl4AJDlzRcbko2iLO29gt2b1JmDz/jXCwbrzYnk+//vdhHjS6IFa12+gIsp2X9v+0A3FHSlbXC2D3Hu/nuq5wleH2oQjzQlUYb0/dsWZ8P53NlrSoNxYm3PsyXBL56cmuk70sjNTPcb0z2aRFL9qgClBYGUS0HzmmBSSMTnvQFQU5XGrOFFtBJFfEaLkWfvYdrJhE+wnCmI973/VKA7/QG9zM3xuGP/LC4MW8+S5qcvfqFLG5czOztu4jB8Gi6HwI7j0GphM99gvadlBH1WGrcrFi1fp6+QWfwnw+zWN30bIV82UxJgEYGx0r+CqHAsCAh0u8RxVAcvNDal2kFNz1LzpyzpJDOwxGhzlmtoht9fvA3JV1+NbcSK2fZOJRRUj3PYLz1ZT2CQUC0HaBRggS71m5WE2nrx4+de+IjRi+pbK4UhGEV+dDAAAiI4VJdcxKeKzmMnne5ln6GxRxLTQqGEPIgu4TySUR2Yok8sVVUz4nBiYxukybf/SECdi1MWhLnGrQRNvnaJBEMDnobT7HUUf0KfOybhZd17CHKN0zDCtKM+tTKlTYRyolE4gA29SBlDb/Meo7QJ5qgzwVvIV6/vmf7HKXR4hYVSCvVGCzTlxCLyHI6FvbEGk6Obyx8an9Xi+F1kOFa87SmautaCxHVySZBd0BeV8BumWx+1QtLAxfdGADmli8cNJWrEcSGrhffLzJf/+/Z/z
 2MNV4nf1
 D4ShTk5CEEIHup7sZ6qCmskXH4ECPenXw4QDx5TSHGjfH1+zSBKM5lcAzFkO69jJxg9qYPgDUM4rfNRzEwwid8WNGzHba14IndGRU/hSYWACanitHdI2qPn61ndpydDerCBsCxHQaiNGA9yWeBllZ0zy1k7fOp0KBMNa9IKi4WwRL7hvuvBLvl+AIjQWA18I0ALf6rMmKs6mZQeBgNpGDdEpG7T9GwP4ppmy6Voh+DcFWHjZLYcV9vLRwqoCOPZxN2ey2hGoufrRjJSonYi1WxO9qtlZrrn8seWdojwcEDsal4e1qar+dUNyjWII2nYkO8e/bwRtxaBOIM+nz5P8v3MZoDxm3/oPw9Qyj9PFxi7d6RbxnnKlGubRQ4iR1Cp4ctq6orkaPJmse6JlOMSLIv6Em8kg2A2urNhtNNquV+NzEMdI+isqksF2RxE6h6VGIDcEuj/DrS7tCTLC1EBhcOeF7FdRrYzUaJi73Fn/gTf5vLb/2Hxi4BjRcvu6hPJmyH98e
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a DAMON context is configured with data attribute probe weights, it
runs in attributes only monitoring mode.  In the mode, the traditional
page idleness based access monitoring is skipped.

Users could manually do effectively the same thing in more flexible
ways. They can use a set_pgidle probe prep and a pgidle_unset probe
filter, with flexible setup of additional probes.  The API callers
should use the probe_hits instead of the traditional access frequency
counter (nr_acceses), though.  Some callers such as DAMOS quota region
prioritization score logic would need to be aware of the mode.  There is
no core API for knowing if it is in the mode, though.  Expose
damon_has_probe_weights(), which is effectively working for the purpose,
to DAMON core API callers.

Signed-off-by: SJ Park <sj@kernel.org>
---
 include/linux/damon.h | 1 +
 mm/damon/core.c       | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/include/linux/damon.h b/include/linux/damon.h
index 45c82f536da5..99f57add0106 100644
--- a/include/linux/damon.h
+++ b/include/linux/damon.h
@@ -1195,6 +1195,7 @@ bool damon_initialized(void);
 int damon_start(struct damon_ctx **ctxs, int nr_ctxs, bool exclusive);
 void damon_stop(struct damon_ctx **ctxs, int nr_ctxs);
 bool damon_is_running(struct damon_ctx *ctx);
+bool damon_has_probe_weights(struct damon_ctx *ctx);
 int damon_kdamond_pid(struct damon_ctx *ctx);
 
 int damon_call(struct damon_ctx *ctx, struct damon_call_control *control);
diff --git a/mm/damon/core.c b/mm/damon/core.c
index 2766ebec0150..47295ac44408 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -271,7 +271,7 @@ static struct damon_probe *damon_nth_probe(int n, struct damon_ctx *ctx)
 	return NULL;
 }
 
-static bool damon_has_probe_weights(struct damon_ctx *c)
+bool damon_has_probe_weights(struct damon_ctx *c)
 {
 	struct damon_probe *p;
 
-- 
2.47.3

