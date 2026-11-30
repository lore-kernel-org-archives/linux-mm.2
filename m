Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B3F6606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 00:15:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ga4WQJKB
Received: by kanga.kvack.org (Postfix)
	id 4AF926B05B1; Sun, 29 Nov 2026 19:15:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 45FD56B05B0; Sun, 29 Nov 2026 19:15:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2D9A26B05B3; Sun, 29 Nov 2026 19:15:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 021E26B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:15:42 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5EE4C4090C
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 00:15:42 +0000 (UTC)
X-FDA: 85489866924.02.3FAAED1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id F154A40007
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 00:15:39 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ga4WQJKB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795997740;
	b=MBGY83JSYXSczOmSuokdPo4NM+S+A5Hd19/SWY+MQwFkxx5ZBDjiYiuYAUag+cAZLnYwWi
	EcfJECYw/QOOSrkFklZ6VPAuKvJaTKPZWdfsDPfNd9gvh6Ry4eXDIIdlDAWQa07U6n4gT0
	PNT4VKnaFmW2HikFaj+zZcCu0P4ZTYQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795997740;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rwcmFTJIsFsNcc14xjyx5xWoF+UDgJFol4tuhMzfeXo=;
	b=jevB1n6WAH329hSr7YY0I6hKJOBdxsBGsBN7knitG6hOkgdG4hLxP7pcZJvO/L+N6XiQiO
	1O9L/6NjisO1esk2OlDY2JHamr7oewP11eVv6SsQO0nKdTeKCW0VcZwQbMOI/oaaXz6JIt
	rmoI8/oQMRo+u3lLjF8iCsnOp1z/a6g=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ga4WQJKB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 345D54446B;
	Mon, 30 Nov 2026 00:15:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E89701F00896;
	Mon, 30 Nov 2026 00:15:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997739;
	bh=rwcmFTJIsFsNcc14xjyx5xWoF+UDgJFol4tuhMzfeXo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ga4WQJKBfXx7VZDfck5lgym72qzvpeOrKVq7fSFmcW1xeYWbHvCASHn34sbF0LTkM
	 K9xek3Dw5UDR3kv7Zm9gdwDSGUBPztidP23kpgAJsuybQJyc+kuFw4jTyi/Clk0kuz
	 F6NEIYoHURuBfyxESjekFe2XRLWAdi4IlncAAFI/73xyM6RdUeDAl/hUiwhHsX9l3J
	 KsB3wvPE79ItL0dp7VZA8c/aw8rK3PphLP9l9hGloLGm5bwhNFHI3bjx1j1nbyBwX4
	 VgYZAXIGjTUKLyo+l1hiQvh6q6a//dFppGidwt4ITxKvEo8cut1SntPUGU4kuBMcT9
	 Xd7ZbMDlgTkeA==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH 1/2] mm/damon/core: expose damon_has_probe_weights()
Date: Sun, 29 Nov 2026 16:15:28 -0800
Message-ID: <20261130001530.173703-2-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130001530.173703-1-sj@kernel.org>
References: <20261130001530.173703-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: F154A40007
X-Stat-Signature: y8x6g5uf8cji9fkh95eiptzg4ewenet1
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795997739-14175
X-HE-Meta: U2FsdGVkX1/qnUYxBMeS6AmSGa3kJsblsrqaNAMl0TG6OnSPweoAueuft+AzqbALbTuEXDhP2pybS82X+IAlq2w9KaSxs4tKgi92qp3fLohBk4a6DZhlC/NiTwLninZg/lU0XHDzLwN9YSXeZRlsqEIthWunJmXB3cZdYCr9fHc6pmTEIsUY9Ozih4JklhAq9cgTfmgvYr9ogxLAkh7S1gSPE+gA2YQKEHMEYOmu3NP1YtiVeyIQnq/kUcvVaPM5gnWvRiJHTy4Q4IxMGYHxhlshkbAUWxL28aUeuZ8DDbyjk7bvLbf8JJW1dWaZJ9hbyGif8i6VZxWaN7AVNyx0PJBSo/tq2CP4Ei0RKRvjS3LIllN1vg2ob3c8xrbECEqXSVGd1xHGnIFmKXy17X1xdaF8O8/k/OJEIXMS2sz6VwFR9aHJRtOuwt8umncH/oSf0vMB7vUB8trLHc7iuL2T5AjTPBI7SycMNaIoHLQaR+4tB9L2QJnfDgPlgkSkHiWeW0GzORp3Rf8lLUWiC8SNjtUkla9XOqN0xXMEmSjUVOJrKu2+odYLyDu23As7qbSNs1lTW7kOiT3F8WkYreU+Esqw0S8Cfv70A5TkDsMZZtKk+CU8YfF5t2kTaGuQv9iztEO9VY4LlMci+KK29rv/rHGd1r/kW2DymOHGJ842uBTGpKvPGVk3i0fuyellwoIlpT19ei2A8PKkkZrf+MPyUfO1WyqXqtHTpvjopmtCUw0THwWe+pf7oVxSHu5Kx7CL73nvKEEMN1JkB3Z6W8l2qt8vQvTtY1G73eIqKIvPjvJx9N2XUNY4xUncwxjOZIjUcy/wZMh2TyvvZ8Uei+VA9xJjLJUbusOBM4D3KNNqwoa9VZ2M54U/iJjgX/nJgHfBbpPM/dd2f4lgrgmEkBuyyTWXMnZ8NqV+IafsfS/lGCxoUQtr/rUErPrWiZf0QnfIEFVvOj0P1+XZf4dUqBL
 YJZMiNzd
 bXCin229dyflAhbbmDhv4v8d4BDD3gltJR0CQOy5bm+f++KD50Cqkzutyje3sNU5N1rebDCTsqF40e4+L8Stoc3Q10hZcv9rPOBNXgyY5DIySREqLiGnNnROOmAY+vgMo7AxF4yI2FWa1S5W5hP0p3Xj+/VschHy26twILRXal4kQQwFZj7t8Pex96jH9XCLIVQUC1hapETm+vfSizZ4zy2NaXNflspKPMFTIdMyEh2moomKwtGsNBD9INheWtae+3mWku97USkIp79H/252tRxrLadP3FBi7NRRgsW237b/vWw5RR5crxco8Y3dFDRe4m+hNeUTG2Z7fVvtuIjV5+fWOfJi9AWj/yhpUYbMDx42ha5WnRKSmjqnhyJT6woI9eG63Ld1hiTrnguaIEw/+IUibmJNVoEzSMn65b9xxbPc1sQJSDLnWf0oq2WYK3NVBg44fAMhMMFo6AK9cVFoaF+uqJwKO6pPIZlOAUfAKELXcjY1iy1Le0a/xGwMew6kS7qbl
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
index 5eac19ed99b1..96a95f06eb73 100644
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

