Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5C7E3606CFBD
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 04:42:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ld8ktPwr
Received: by kanga.kvack.org (Postfix)
	id 71CD26B05C0; Sun,  6 Dec 2026 23:41:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6573A6B05C1; Sun,  6 Dec 2026 23:41:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4AA0A6B05C2; Sun,  6 Dec 2026 23:41:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 16A196B05C0
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:41:51 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8A75E40911
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:41:50 +0000 (UTC)
X-FDA: 85515939180.09.0246601
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id D407320011
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:41:48 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ld8ktPwr;
	spf=pass (imf03.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796618509;
	b=oWsUvzvWN9dndQn6q8ELn8Gef3IIvyQqJWagCJ/m8lS0+RWwGd4ST0XYBjXqNW4lZ7LBcx
	ba5QmHodDelEgk3A0qY2WxiSyuys/qPoLIvjnhzIG72FwFuTQi0UHAfW1SkVuFkV1gcXMB
	tN+yIWZHXFmrOG2oqUa3phfJCdy8AJ8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796618509;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EaMmUHzr+PwXJYLLI/IVE4sbwD1hJyUu87Lm5M899fQ=;
	b=GwHJssiyh+Yui/y0b+B9uTGKf/M1g6HjCAsfMzjWuQLmEoZm7z/FoFajgRtYANoeuM52eb
	krcU35gcq77sIv198jjWo0NECSGnVm6ql2NhzdDjZucXdXtalq5srUiS3ZYjdJO2yi2/Jc
	rL9cQtazsMWwRDsR7mbai9mW7+O7eDw=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ld8ktPwr;
	spf=pass (imf03.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 5001F60D5B;
	Mon,  7 Dec 2026 04:41:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4800D1F00A1B;
	Mon,  7 Dec 2026 04:41:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618508;
	bh=EaMmUHzr+PwXJYLLI/IVE4sbwD1hJyUu87Lm5M899fQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ld8ktPwrXKKfqRsLPaD08mU6sTkXS3I7M443f/o4tL7o5QxWLeOuUYQfwQE3zBNAv
	 BFkcnhf8G0g8Ropr1q8NGOhm1ySPYBR18oAErKSgIDWO+C0wyHWd9ZdyPwxAWKfR+H
	 gSibBkHsqABMdrF9i6VSrPNuz6qiCOeQ96vfG/Swu1ohK3cxn0IWDjJca+IpdayMrx
	 12P9mML5SScyXlMf0oWhoL/Slw9W0b6vzFHEEs54Pt0Dx3dDZrL/dXtTR9zfJobgSX
	 8JIHhwMu9avYVI+A3xDnBdLlth4P1XSyrGPc1eM0g8yQEMpDPXIgsUYvCrbwtIp/Hf
	 wsFhqmxrtGHcQ==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	bpf@vger.kernel.org,
	containers@lists.linux.dev,
	linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Ben Segall <bsegall@google.com>,
	Christian Brauner <brauner@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	David Hildenbrand <david@kernel.org>,
	David Howells <dhowells@redhat.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Ingo Molnar <mingo@redhat.com>,
	James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jeff Layton <jlayton@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Kees Cook <kees@kernel.org>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	KP Singh <kpsingh@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lennart Poettering <lennart@poettering.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Matt Bobrowski <matt@bobrowski.net>,
	Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Mike Rapoport <rppt@kernel.org>,
	Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Song Liu <song@kernel.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: [RFC PATCH v11 13/29] security: Call namespace_free hook without a security blob
Date: Mon,  7 Dec 2026 06:40:26 +0200
Message-ID: <20261207044042.3902629-14-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207044042.3902629-1-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: D407320011
X-Rspamd-Server: rspam03
X-Stat-Signature: fwxarp15k1oide79z84s79cnfp5yijhx
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796618508-728747
X-HE-Meta: U2FsdGVkX1+uEQPsRtvAcuSmfNbGgamEuB0s6uNF69cnwSPrVQ4iZiFUFM8OKyFhQH9yvkmD4vmh2gr9YXjiIDxkq5GiUqPyaOdztg7Ci9cb7HuwCJ5GaiQuKnkapcqSPUXxUagKh2PqSfntkmYuH6oRAs3TWuIExdH30oDreARVEMGM66yvNzeEffILPXjvzcBEeau1RLQuzO1mTSEK46BR41UuIYQnQFGRnyAjxue15QVscxc2CwUMTnOavQlOEEfpNIYEMiAIwMmbiuuouZr03t8JIh3y3UNBPj75uM3Unj9lIgNmJsfIBjdtwgTxuxrJmWQSgAn0S3KRkVDM/eWzTsElcERWEowcfHUqhW6ePtIx4V41meX3cSunrTGCsbo3w53sBLT3zLf5BzPQ8LIrdpvengvWWx3rqKVYON1yYUazJ51Mi7fdHXsFuZ0Mr1jv7gQyISMA5JyCKDMrCri4q1F/QH/Oag/SJiVtQx3RXzMrVy2HtOU0LQ1ra8HRSxyLahEUMtC4XYHqPOZAgg3bQfsiRB1Dp71GY52vBZsia6eZNEnWHXe29VOOyIIo/xBU8nXzp7mWhxCCJfYEpSDX7c6mMWjNNHCWkeB9A73ubJCbRGo925m0R/PG7n4fy8/7hTx7td/Q6sQW3xA0vCVF2jzH/TXL3zOrd2aAryzUfEqF2E6TD2rv80VKGSvrAdEdfqNH9nXZyB5MiVr531SbB68UU2eczHswA3GxZLyR9RZ6DozNvDSUqdxUhzVd8P/kXqpLPWa8wwECV00kzXrjAyaA+vTj+GyGGWwWkSIVsL0EmNrVKm0U+zmEYOWcqcpT/CyqwmAO7PfD7zUht5YXI+R9TpmHmxcBtRme7GHeDg1+VJBGdFtwMRfCDISM+48YzIjbDb25Klr9PLyWA+jYZFCBS3OL5pvYQcw23GQX/KgEtw+fHvR16Z0M2xikQdqVjz0lSQ9I4MyHt49
 +VDiZRWJ
 xuu64QLg//0IRrKlT7OVYJIs7vl8WLL+Q8ycl5+vh7ZoSdBSayLpdmTtjfJm8cCg+S6On3MhepEVOTcGYD63wg6MetMfB1aGRcyorQqeSKB26Wp7+hUU1g8SoZP11O53NZepBlYSNUU/CFnOsOFEY5zc0BsTkmvamCMFe89SzK4U1oYqjJPk/ZOacROv0i+nFVsfLxV/RDBWcNxQzxdAMXPyaLCwRAGuzoMupzwFOyOj1BaiUp1mCBOOiIayS33o9Uj+UjbuYTl9DWJEiU37DOLrYDAdzcQBaI9Yof4RPKQjbrGRMm0pd5t2LHKZal2a3khvSKuLWZCUJ4itio8k2265wrDG016NPGpRAIrnNiD7H7MvldL2a+kPMs77tJHZAPYrsS3ZHMbQXExja6dEb15Lfh9U0Xob9ToIDq3EATZJpUaf3KX4x8nll9mdStMroiOYQR6Uc+EIRY+FWXbYll8b+/EMtKhsMucon1lLTUfifGPmiEdzflqXewaqsdzmHy/3TANIJb9+8HqKvz1WAjjaZPM+KYJ3C8V368/wZVzlGTri6abfaszUmzQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

security_namespace_free() returns early when ns->ns_security is NULL,
skipping the namespace_free hook whenever no LSM allocates a namespace
blob. Policies that keep namespace state outside the blob, such as BPF
LSM programs using maps, are then not told when a namespace goes away.

Call the hook unconditionally. kfree() already accepts NULL.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 security/security.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/security/security.c b/security/security.c
index edef3bb3b939..b7d57ca7197e 100644
--- a/security/security.c
+++ b/security/security.c
@@ -3422,11 +3422,7 @@ int security_namespace_init(struct ns_common *ns)
  */
 void security_namespace_free(struct ns_common *ns)
 {
-	if (!ns->ns_security)
-		return;
-
 	call_void_hook(namespace_free, ns);
-
 	kfree(ns->ns_security);
 	ns->ns_security = NULL;
 }
-- 
2.47.3


