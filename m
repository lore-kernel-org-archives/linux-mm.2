Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DDF4C606A33B
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:40:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jiRIZlIR
Received: by kanga.kvack.org (Postfix)
	id C7C0C6B061F; Fri, 11 Dec 2026 11:40:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C51AB6B0622; Fri, 11 Dec 2026 11:40:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B91716B0623; Fri, 11 Dec 2026 11:40:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 816396B061F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:40:08 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 13BBCC0A95
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:40:08 +0000 (UTC)
X-FDA: 85532264496.09.76375CE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 62D8F100012
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:40:06 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jiRIZlIR;
	spf=pass (imf14.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797007206;
	b=18KPVCqWSE1ppm7+GkQPtvFkV9P1mR1jg114VeOkcVMX6jz+f2rrohoHJagPpJvMNqhNOE
	b+tDWRlHh2baIv03jMKhYDx4YxqzCQBAnuuz40yVFbcoX/fZKLROvdmBJoTyM6vw0zIxxg
	TL65s9vszUPiketcyGFu51DXiY905Cc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797007206;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ldPh5oK5Q32y43E4G19w109arBFLflT39Yt+bHCs3nc=;
	b=VQ0utStonS5jSBNAU5U0YmlcYP449MFNI0rpMzJOkg62n9fCIgKq5bGNo6o1e6N9mLkEGO
	VkN08jL7JmOKO3BmUzBfuyNBTlupDkjJHyi2yZWKHmo5n3E5fk2ooL/qHCmboFf37b8/3B
	Lip5hVj5rZUCNn282TFgyVrT7lHr8ck=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jiRIZlIR;
	spf=pass (imf14.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9BF1D4357B;
	Fri, 11 Dec 2026 16:40:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 168241F01568;
	Fri, 11 Dec 2026 16:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007205;
	bh=ldPh5oK5Q32y43E4G19w109arBFLflT39Yt+bHCs3nc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jiRIZlIRnbJQ26LEGriFPWeA3yvpeqv2gQpAXKq8Y+0U24vAtVQEtZb4U0d5Y3sXc
	 /WITLlu0Frn+1sSSEVcduaB3om0bv0oei7SW5/csZFS0Vr39kzsWVaTgMkRI0CG5yM
	 vUG4aElgSWbRWdCSNanx/oTJgJYmPguPKlWwjDWXquiXxqX/NTSZgU8agXHiM7TAmC
	 ujjtzPydRmJ/BTLzCETpNbaFvJCqOq3n5ss3PWPkU7AG3U9uLSs7So5Sbds12o91Fo
	 o+aXZlWn9GhQR/n2DZOW1H9urUoIz+yt8yrDsXwYM/PsfQpDqprBqeyuVfvYbwHwV3
	 FSFQAcfA4PdAw==
From: Yosry Ahmed <yosry@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Hongfeng Chen <hongfengchen@xiaomi.com>,
	Hongfeng Chen <chenhongfeng0212@gmail.com>,
	Barry Song <baohua@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [RFC PATCH 07/10] mm: zsmalloc: factor out locked object freeing helper
Date: Fri, 11 Dec 2026 16:39:51 +0000
Message-ID: <20261211163954.2782889-8-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211163954.2782889-1-yosry@kernel.org>
References: <20261211163954.2782889-1-yosry@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 62D8F100012
X-Rspamd-Server: rspam03
X-Stat-Signature: wobg1t4q8scghmhg75mwy1rzwjr41o7t
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797007206-695711
X-HE-Meta: U2FsdGVkX19GD2EfTriXnJAb9HTtWCRE+8QQm7/MCsXnq4/cpoKesQZ/6ZBxf8VGetERYf/9ySgBlffcrihDYt3U56FJh++pLzKYcYZcAtNsLaOKCQTt49hV4+3lTfSdaCGwwzq2QU9xZSZ+Gf5p3ms/dDc+XqD/AuUwrzRvZFIzkzWqcR14vO+cHNbkXWn1CnBobA6e7h1s2LnaHFp2K8cTgedAOmjZKmwL31xpsXnrZuDWKbcf4WO+uZIZaifsYhLAWP1IpuGuYkfw5+v1+2+KeYIhhlTFDLc6Qylhl7V/05/irQvaN0XLbgg1QAc9AiG1axq9Mnb2pWCP3L57r598dpZRJGOSB7f6K5G6kW0/ND4eLLQvdM5ho5b6vnT3+U5cr2vb6YKd9cpXYLnuu5GUHSrhycejPwzuRT8RP88/JB4XdR9WJd9kyID34k+fu3eeP9LYWbK1I3KS/5vS6jLGxTPlrwEpTWU8rOVnzaDpyhgPcZPwbGVj8jPBmgtx9Jr/OUKbPBhyMrFV+rSzq7kzYHrAfIN9O690kcipEGyVW1KnLcdqaSg1+5XwBAKQhUoUltqiHK51uAu0SfM6oB+RbAbUPp8mP+grU6xShpvHp09zJGk5ZTkp8DzAHbis/McLPsXfqRivLswMqYPqmwFrytH+LQ3ifi6zDSnRvNKFU1bmpO+4VLHt8QvawrJl1kjOHuWdE1ghU8lPADT1R05FmxlRyKKlSoTlRGL6E7zFwDtFWtJ3srQ/ehWN+8/VOpVnf5o+ZAO6M4cqO2bXFJ5T9FgHE7VAp86wjL7/c4SWBiJk14jWw6lKKkmDnfEzpohS2QMRzjCVuzaxKXxiFlU+gqlFK5LpcJLsgaI3ZzWMmEphBz7rKDxPhh9ZCm505jBni0k2xGxQNbGbe/HYfa1hhvz0v48xis7WCk48le3GwAOl/SxkWM5uFbS7KHbSxDVC14kyWZm6EsmcsKO
 2O3HzDU/
 bp4gsKM94LF3feTGVCktUKZvnW7uHBUwg4DnMa3oeF81vP6ZJO5E4iODQzq3zKqvIZ7jFxqlqUyKL2JRuLrL46TTA9iQeygZbIr8+yXxQCRU7adDaFEgGkjNX4YUZetbg6c8VoJqrNz+pjPd/dqbvL0zBOSTnxHGuKMrHaqfTA1sHsROPnOEKMCbJx1IeWjS5M+cJB6410oR7fuC+ptwl75FWTgBFhNYY6PmxyKCE96DBzCmyL5PEK6kYLkj4eboPpVu4mRzGY0sDbhY0o3YJMg5mdUXcNPBVH25cZUyVJebJ+MSbUK/g6T1X+FNIn9OPANQovKh7DRHBklsERYjGa4goXrUkHZ8yfYRAuTfjikZK/ub6ANP+WlF4MQRwUZL7U55JOVlCX6AEL9jnf8PjUSYE59D37fbtAgEl/ALKbo51FWVsytkxcwrZY5nqDf9dUQHnZEmB4ptSSj7GxEjm95MWVw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Factor the class->lock critical section of zs_free() into
zs_free_obj_locked(), returning an emptied zspage to free locklessly if
one can be removed.

Instead of calling obj_class_get_and_lock(), perform the size class
lookup and locking directly in zs_free(), and resolve the handle under
class->lock via obj_get_locked() inside zs_free_obj_locked().

No functional change intended.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 mm/zsmalloc.c | 35 +++++++++++++++++++++++++----------
 1 file changed, 25 insertions(+), 10 deletions(-)

diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index 4f5fd805e2771..533df6d38e37a 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -1490,18 +1490,15 @@ static inline void obj_class_get_and_lock(struct zs_pool *pool,
 	obj_get_locked(pool, *classp, handle, objp, zspagep);
 }
 
-void zs_free(struct zs_pool *pool, struct zs_handle *handle)
+static struct zspage *zs_free_obj_locked(struct zs_pool *pool,
+					 struct size_class *class,
+					 struct zs_handle *handle)
 {
 	struct zspage *zspage;
 	unsigned long obj;
-	struct size_class *class;
 	int fullness;
-	struct zspage *zspage_to_free = NULL;
-
-	if (!zs_handle_is_allocated(handle))
-		return;
 
-	obj_class_get_and_lock(pool, handle, &obj, &zspage, &class);
+	obj_get_locked(pool, class, handle, &obj, &zspage);
 
 	class_stat_sub(class, ZS_OBJS_INUSE, 1);
 	obj_free(class->size, obj);
@@ -1513,12 +1510,30 @@ void zs_free(struct zs_pool *pool, struct zs_handle *handle)
 			remove_zspage(class, zspage);
 			class_stat_sub(class, ZS_OBJS_ALLOCATED,
 				       class->objs_per_zspage);
-			zspage_to_free = zspage;
-		} else {
-			kick_deferred_free(pool);
+			return zspage;
 		}
+		kick_deferred_free(pool);
 	}
 
+	return NULL;
+}
+
+void zs_free(struct zs_pool *pool, struct zs_handle *handle)
+{
+	struct zspage *zspage_to_free;
+	struct size_class *class;
+	unsigned long obj;
+
+	if (!zs_handle_is_allocated(handle))
+		return;
+
+	zs_class_lookup_lock(pool);
+	obj = handle_to_obj(handle);
+	class = pool->size_class[zs_obj_class_idx(obj)];
+	zs_class_lookup_unlock(pool);
+
+	spin_lock(&class->lock);
+	zspage_to_free = zs_free_obj_locked(pool, class, handle);
 	spin_unlock(&class->lock);
 
 	if (zspage_to_free) {
-- 
2.56.1.987.g2ec0ab4260-goog


