Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6AA92606A681
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iFf802y9
Received: by kanga.kvack.org (Postfix)
	id 540BC6B05BF; Thu,  3 Dec 2026 10:14:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4F1276B05C0; Thu,  3 Dec 2026 10:14:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2A81A6B05C2; Thu,  3 Dec 2026 10:14:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E8CE96B05C0
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:14:03 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 6904580729
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:14:03 +0000 (UTC)
X-FDA: 85503017166.23.959C3CF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id C0F8D2000F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:14:01 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iFf802y9;
	spf=pass (imf31.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796310841;
	b=7K6mjX2spkKOxrvzOpjSBINCbObx7LQwGaXsEwc4ZvyoBLK44ZcE1UfeGbJwxpP/LxfbaD
	sBOhlDKqstPg8zqmOd1Fp1ZLrba1p8RE/QW7lOWcNA/id5OZrNFpA+3yJHZLaXu0z0r61k
	RDdFkXB1Nk7jAJ74UgsjPyRKB3U6D7I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796310841;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Al/kgSIpow6ic1x3oFyon4UKQTTHwhBb4kjKkKmKs1c=;
	b=2tUPBeKmjewulnCReHaORmabBR/L3Qd+EjN7RjTd/+prFmmLjhkTpPfh6A74wOHfP1DgLG
	2rsNwxQeScxUx7bAgnx0S1n6SXFovVaubjObb5ddwL/p08dz6cAVvNCuXh89W/J/jHiPNA
	6EpJW9XzuReC09QQknBwPLmeguqBlQo=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iFf802y9;
	spf=pass (imf31.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 179A0407CF;
	Thu,  3 Dec 2026 15:14:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8364D1F0089B;
	Thu,  3 Dec 2026 15:14:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310840;
	bh=Al/kgSIpow6ic1x3oFyon4UKQTTHwhBb4kjKkKmKs1c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iFf802y9IgW8ZzhbMjiSmStf4Qu0xi9mGgoCiBeG/VBdvjFbXvyFHIqqF5RzotKFX
	 R0ssjI7ZjCrslV5CHauPSWtnbCTVQPmhAv2qTnlc7wfQFGnPELxAw87aPyUH+tFVpw
	 3NuPqwXpP2EybAbl89szEuODRbVVoLYPwkZP5g3gk7ZSUtbDnHtnTBi5yHJeCq6sqX
	 AOny9Y1hi8nBa++2I7HDzqwPPDjjRBNwlmvuVJbrJrymV7h8yl1qOQGBWDAdj9pynj
	 EtX9v+zAVjEX95b6E13dI2C6fkEe7SawALaSzoyOQVwYQhhpBdm2xQyJDyIfxBRcAx
	 TANQYRHQOSUHg==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Aveline Noir <jm5905938@gmail.com>
Subject: [PATCH 1/2] mm/damon/core: expose damon_has_probe_weights()
Date: Thu,  3 Dec 2026 07:13:50 -0800
Message-ID: <20261203151352.731319-2-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203151352.731319-1-sj@kernel.org>
References: <20261203151352.731319-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: xkwrmharc93m1ok5rmxbmec6rojcbe63
X-Rspamd-Queue-Id: C0F8D2000F
X-HE-Tag: 1796310841-673249
X-HE-Meta: U2FsdGVkX1+U/ZqXpTPigjPm9kXeWOCIK82puKV8+ypmn+RIc75ly+SF0pIcZTEbUNxMBQ7alM+PtYmtfy0oq2RCwNVIN8AlWm/cTh0/1hMpQiMKLJsGkRYRBtlkCiOLJGxR802J4AJlg38c6iCfXHy7sDq0xveBtz+Yq+5zyJvz24m2c+n2HutVeEwK+rzshfWMRB7SY95Ebzfauj/yxd9XkgGkOl05+rN1M6Us5gZIaTy1cQxMJNzX1qc4YmdHrI1eibJh0W7kenU9EuuNp7Bd8dACVZ0o7jFJMNCGpa40Y655pyVjblV9FVXDH25lcq8ML3fubh4z33TbibqC2ukpHvCbbvJHffEz9cHmRxTYLG3uIudHrfMlIveY0vpJ2XL2wOVBjSBUVKrt1ZL0DQUT1EEPqdIwgkDV2lfVK1p5v25N5wBmTH2h+q2f47QtDynXgfWopBHFogkV8geoOrA5WFFbVEz0eqdx87Xw3mlhQnqgVpR5s6H3SUBUnXUXGZH49vDCHmrtuAVCXCqlDDzl0dBGPB4n7KXduqMAZq+XjVWY79nW714FQ2jBgxif4nEvDGtrSnlnfRXIlEREhw27b4m0LKW3ZYlKSUH6jxJSUr4h9xRnkZOHvlHpkXbbquS9aPzpVPA9piHVAxm2nenVxA3ma/ekvLlYB9R8IFx9CQ+cisFkERBep2RCR4iiUL27GcRZx/TCSDwfCE6w9O4WZV1fyQCZI8YLmvMycmEHVmJCAKU0JZbUMs2zVSX+DggoRwKjL/27DLaYt/qgJ9TYOLdLNaTfZD6MPlVsQ3UxPoiciX2aX1Ap4yR0MlM+4MHfsvcjxbqRsX2XlcwApbYQxw4Dr6/cmNW02SSz6NLWBNw9JtVc5uQLY46yEXYUqSQlGBu+Uvg6i45dUMa7vcClyN2fa6cJlRRhk2bjzzH5VmmN02zNO4JCQx9MHiua9Hb3YS5rdB+9G6TXdYa
 2WpiCdL6
 zJYVPxsO3WBdHqEKsrer8JKgKrO987DayL82YWxJOmCHXOXmL0xCh3b2emb4loTMpWur5IhA0mfNBXsrLXghk1dIxQKGsGWEECeYDuZ/rQdM7JHNVeXypOsCrE3Th3Wj1a/N+n/6nfSkmFL0XRZtbrXELV472G5Jmx7RK/kgb6g+mUX5rAL4glTHRnqspUQB4CUBFYrUchc7XH0hs0C7fw0bhX+9RFHjfqDMhNP314hzZegysG6wBghjV77jY+9T5FbPnES3wqTdYvdBTrGbmBGGm0MHRVJdPNgGGCu3a8fv0Y6Nx2imtkUJz1ZzWdeAgUb1EN7/+y00ldcjhqdpijIGk2y4X3ywS8GYbZmHWdSHseb7/RWPn4ewkVBpbDrliojVPz8K3qWjusXt6DUwZfeIo2DiQPLPQRAVfbnRThyIpD4TfsM0PUtKXolCt2VzvkOf4e8eCZMw3VSQc6Kif0OOnmb4EDvvdWXVkFti9zV+WHtLq1LHLFrr98tNVsXIuyX1izL9UasBlwvKxHMF7T6vIfg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a DAMON context is configured with data attribute probe weights, it
runs in attributes only monitoring mode.  In the mode, the traditional
page idleness based access monitoring is turned off.

Users could manually do effectively the same thing in more flexible
ways.  They can use a set_pgidle probe prep and a pgidle_unset probe
filter, with flexible setup of additional probes.  In this case, hence,
the API callers should use the probe_hits instead of the traditional
access frequency counter (nr_acceses).  Some callers such as DAMOS quota
region prioritization score logic would need to be aware of the mode.
There is, however, no core API for determining the mode status.  Expose
damon_has_probe_weights(), which is effectively working for the purpose,
to DAMON core API callers.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>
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

