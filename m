Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CFD47606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 01:12:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VXVvz4i2
Received: by kanga.kvack.org (Postfix)
	id 11AB06B05BA; Fri, 11 Dec 2026 20:11:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0D0666B05BC; Fri, 11 Dec 2026 20:11:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EF9E56B05BD; Fri, 11 Dec 2026 20:11:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B48B96B05BA
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:11:51 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 2854F160BCB
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:11:46 +0000 (UTC)
X-FDA: 85533553812.07.E486336
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by imf13.hostedemail.com (Postfix) with ESMTP id 6555B20007
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:11:44 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=VXVvz4i2;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf13.hostedemail.com: domain of 3T58cawsKCGAL8K8LESJ8RGEMMEJC.AMKJGLSV-KKIT8AI.MPE@flex--namangulati.bounces.google.com designates 209.85.222.198 as permitted sender) smtp.mailfrom=3T58cawsKCGAL8K8LESJ8RGEMMEJC.AMKJGLSV-KKIT8AI.MPE@flex--namangulati.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797037904;
	b=vTCku8toPoelrHli830RWmRGoKO7e/e1YrevfAC2ozI337CWYJxq+trwfabL14Ney4wYjs
	9xZeyx4SsqneCtxbHcyrVflkrVFHcyGPQN8SvllFE79Vs77mKDJDYI3OrtdpQvETbW+EWc
	0w1UprQGE4ZeInKd+a9tXoWICwTxGi8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797037904;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wNpb9oXxdR28TkSe7BKK1iMKviNdnbGsrieR+TYhuCg=;
	b=IJ1mzWRV93Mc7+1clRAS0ZsYYjPN/W0b8AnKX6kbbJmPxnxXcNNOef7/vwKuMNndcrBugY
	fUfQDjXou4DFwnMzmBnFWuoKSQq2nJac2saf+LvxU7llO71AUFolb4lWZayWPYC6cnOqCx
	tc5ppdYXbgzZtsrVY8uGgYtsizicfvo=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=VXVvz4i2;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf13.hostedemail.com: domain of 3T58cawsKCGAL8K8LESJ8RGEMMEJC.AMKJGLSV-KKIT8AI.MPE@flex--namangulati.bounces.google.com designates 209.85.222.198 as permitted sender) smtp.mailfrom=3T58cawsKCGAL8K8LESJ8RGEMMEJC.AMKJGLSV-KKIT8AI.MPE@flex--namangulati.bounces.google.com
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a759abf35so280466885a.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797037903; x=1797642703; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wNpb9oXxdR28TkSe7BKK1iMKviNdnbGsrieR+TYhuCg=;
        b=VXVvz4i2PsnptUY21D6kGkLw68man/QqJgZ/eMp0Sd/Q119NRd1ziDNf3m4sS57e5t
         96qa4ZWM0CYD9zRsTEkidOGjl0MHtxkMtOnQkApCPk2o7lJORpIenhuN8stunX1Eb+Mu
         4RK0nGPbadOmL/GyMaVxnlci8vQgghQvmZI56pj0Kj1NU0J9wWh0A+V+L3mOcod4s6um
         htILM+ZtTTr7jTaQI0bRUramx0Pm3OPDWrrMVfe1lbftC70YsbuyMNPKx8MYdZbpSOIk
         F8nTSLDChqL0daDQ33HFV8fRF3Dne6cqB6cCJeTA0bC0dfLP+TJMbIOgaNYj3NHE65St
         zMbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037903; x=1797642703;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wNpb9oXxdR28TkSe7BKK1iMKviNdnbGsrieR+TYhuCg=;
        b=XvU86WoIMQ5Jnni5A3k/ogmrqWp/VvEWmL/lDbXnxb3U73CreeKamdzVwxqra62utO
         mA8kKiXCPVq6rWygUrYwWP0tLAKMW4NTHLl56u3fbMpe3PMw9I50DONUEN64tLoMUfD3
         pN6DW+PXrKhB3L1kfgZSng6LDICXwOqvb5POaDpw88O2GN295r0xJujWBcjQaPQ+RXvZ
         0o+ZZI5WYuxV7n1EbZ5Vo9ty12JBdDVUUK0c2cwk0CM9bHKcqHMnh0L/utIfI5WqmIc7
         1+1LMjpoSeu/mJ3AwmA1ZuwpdkJq2qRzyBzcxNuojpHPZisWPyL5FlOV6tzwyLDfG2mg
         Y46A==
X-Gm-Message-State: APuU4Z9MmK1Z33UnxXx+7MmfYjZ1Oxg50XNEzCgf8ZhpMUkvPDTlsT/t
	Q494IWlocndlqbFTaxQ9mC2u9gtWLtriI59+eHQUfhEcnM8v0zGJ3jQysqrwwAFWU+CXQ/kCdvk
	9bWOrb5NJlFQbAMrKLZEJPfhs3A==
X-Received: from qkbn7.prod.google.com ([2002:a05:620a:a3c7:b0:940:9275:c508])
 (user=namangulati job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:1a07:b0:93f:1dbf:6cec with SMTP id af79cd13be357-94ae6d7d26cmr708164585a.36.1797037903351;
 Fri, 11 Dec 2026 17:11:43 -0800 (PST)
Date: Sat, 12 Dec 2026 01:08:04 +0000
In-Reply-To: <20261212010810.3436586-1-namangulati@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261212010810.3436586-1-namangulati@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212010810.3436586-3-namangulati@google.com>
Subject: [RFC net-next 2/8] net: page_pool: add scrub callback for memory providers
From: Naman Gulati <namangulati@google.com>
To: netdev@vger.kernel.org
Cc: linux-mm@kvack.org, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Mina Almasry <almasrymina@google.com>, Willem de Bruijn <willemb@google.com>, 
	Luigi Rizzo <lrizzo@google.com>, Naman Gulati <namangulati@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Queue-Id: 6555B20007
X-Stat-Signature: ukmj7m93jkwnmsr74ab4agdod7guc6bk
X-Rspam-User:
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797037904-681320
X-HE-Meta: U2FsdGVkX18i6k6u4u24K88TU+fsI96ow2Gqrank+O/fnLVjca8MVL1gJFaXiQ2b3E3TTsVfpduEoTa34GHMpOWuoNT2OyHGoJuQwnfBE1VBnVeFVlHp+LE8K93u03AqcCyK9gn0soa1UeAzdIZNruK9uWNPIGFu9yVeFzWn9pquNqFMpQ9qep3c6KVSDbWfbrdHWZVF4hY6cu/c/voKCZ6vaiVNduAWLgTzsynw+dSfaARx7qJnz/vnfZtHPtoWMiaIF/jpkfLBCYia/jqZ/EpYTWfoBXHuWrMCRBf6nHpZ2tqD5UNfgProiWaAJoudpQ3vEfuRA2clwf2iSPItDzplJQCuLJ9u9Dwf350wi3Vm7JQALSEKCwHZH7kilJsuK3gC6S9xIFYPEf1fmJTKfenivb0Y58q0FyLQjk4o2WzsJ85p+i9clE5mxcd+MG5cLGnRC4BZiVG6gyLIsth9UpL9JG+J+pAk4FZ1iHG6KABkzig14QbLte/k9j73dbHtcTN1/de52dnYvzmmns0gZ9efYcByu3JTzvSLJdE5qN5FN8PsO7ixrwaT1N4BnSnVlFmOFgcjvV5etkNse+K9xGjXIu5FY1B4OV5DwsxNoIt+0On/+60MyXe2GLbCyLd598EEKtrQQYSDodcn8D6ccIJroCiNNnA+Mqu2OzXL80NmYDZmpU6SHvJfvI0M3BpA5kWwuxYU9fLfaiEaiczwhAhLfKqlagkPTcGWVIlQZsnWdy4NgxKR1O+bvSYiANZLqqxvIjF2+cu1MXlCFXPJB58nf5mm1WL+dlAMIt4Jp+FXztGeBnqUJL3fTR+kCnM99AISH9AXVq/BjP8xyQQ1/3B6phn/lzPtLuRANSvkAvwRo7GXDj59aWJMnyJPkO0O3uJEnw054iHd+eT9aDAchPe9T2Ud8hK/cQ2XnLuFd4AQSI8KjqkKqx8qrYsYl8Vs0fK+OMgm+4YFN3gOE6m
 uv8OLrBb
 wWpU6Uj67+ac0HrUqKQFI8nplHyDBzZTqW8sFR8o42uMazYQSwTt9Mq7u4poIwTU+DZxX8Xxwxc6knwA2A/UZHIO1Wz/Z+wd7P5ukP8iHIWH5IRiFJnVc++mYU91Bv3sBKhY7KUuwSW1B4t4Rgkendw7bu3MfeOUlVOBJSA217yJZhkUrdnAnpTVcUh30hsWDwdZVcfNE0dbK7Eqnv8WhnNIGOMXRK7WIlTWEyY3vO3VHgrhMNbG3HUz7hTH8AT0fZ94w9EhGZN/IccnMU4dzVRyHDqpv9b1sdnF1H8+uAI+7GywlFMCWaiOv3OYfEsWcJT4dGk70Qw6xPgKGbxNYdxaAaOcpwai74EDUtlp+bROB1ycED+F022M0p/P7vx6i2vF61HqjTvdOCRrroZY22/xyCJF+7a/hkHryz0l1H98pbCF8jZY0DoEVZdPS7Mep5DSfGwqX2lWSiZsHAwOPTL2K+7A/tqh9+nNKBg6dEm5oK7zrfXAT+F0nVHyzC0vL02OtO1l1W4NCbRSvvDpsAkzzBKbz1eAdvSagkTENBvwFmMBHaWSa0En4uf/jjHY5g55IWKCDprmeLIyvuXYRvg4deee3u/8IoOZm3tJVo/LFethu/SBnkDTE7hjyCmW09ZevCvTlS9q4q1mjcr4dm73CYMrr9za88mYVbo1GyAloEJV797cv551rCj3JAFXw7PPNsOyNZbKj201pVsUHuw8BhvvQnsQnn/+2obuPYCxakNsLanYOaPPCZiF3x8zbUCU+txVVowP3Sifr1KdvLjZ4hJTh1wH9Gm1UKHA4HYtjBzQycl+KOP/pRwVQrW/Uw6Kma710XQ+B34Bihrby6DQ+arxdRQOs0lrB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A memory provider that DMA-maps memory for the pool's device must unmap
it before the driver unbinds the device. Existing providers (devmem and
io_uring zcrx) are bound to rxq->mp_params and already handle this
synchronously in their queue-scoped uninstall() callback on unbind or
NETDEV_UNREGISTER.

In-kernel providers that attach directly to a page_pool (rather than
rxq->mp_params) do not implement per-queue uninstall() callbacks, and
their DMA mappings follow the page_pool's own lifetime across ring
resizes, interface down, and device removal. For such a provider,
page_pool_destroy() -> page_pool_scrub() is the last synchronous point
where the pool knows the device is still bound (just as stock page_pool
unmaps its own DMA-mapped pages there), whereas mp_ops->destroy() runs
only once the last in-flight page returns.

Add an optional scrub() callback to struct memory_provider_ops, called
from page_pool_scrub().

Signed-off-by: Naman Gulati <namangulati@google.com>
---
 include/net/page_pool/memory_provider.h |  8 ++++++++
 net/core/page_pool.c                    | 14 ++++++++++++--
 2 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/include/net/page_pool/memory_provider.h b/include/net/page_pool/memory_provider.h
index bceb5f7740e2f..c56c397dadcba 100644
--- a/include/net/page_pool/memory_provider.h
+++ b/include/net/page_pool/memory_provider.h
@@ -18,12 +18,20 @@ struct sk_buff;
  *
  * Per-provider custom logic must be delegated to memory_provider_ops rather
  * than handled directly in page_pool core code.
+ *
+ * @scrub is for a provider that maps memory for the pool's device and has no
+ * other point at which to unmap it before the device goes away. page_pool
+ * calls it once when the pool is destroyed, after emptying the alloc cache,
+ * while pages may still be in flight, unlike @destroy, which runs only once
+ * the last page in flight is back. The provider must unmap all of that memory
+ * before returning.
  */
 struct memory_provider_ops {
 	netmem_ref (*alloc_netmems)(struct page_pool *pool, gfp_t gfp);
 	bool (*release_netmem)(struct page_pool *pool, netmem_ref netmem);
 	int (*init)(struct page_pool *pool);
 	void (*destroy)(struct page_pool *pool);
+	void (*scrub)(struct page_pool *pool);
 	int (*nl_fill)(void *mp_priv, struct sk_buff *rsp,
 		       struct netdev_rx_queue *rxq);
 	void (*uninstall)(void *mp_priv, struct netdev_rx_queue *rxq);
diff --git a/net/core/page_pool.c b/net/core/page_pool.c
index d7c88c0b67e53..a3bdf1ded3f00 100644
--- a/net/core/page_pool.c
+++ b/net/core/page_pool.c
@@ -1162,11 +1162,15 @@ static void page_pool_empty_alloc_cache_once(struct page_pool *pool)
 
 static void page_pool_scrub(struct page_pool *pool)
 {
+	bool mp_scrub = pool->mp_ops && pool->mp_ops->scrub;
 	unsigned long id;
 	void *ptr;
 
 	page_pool_empty_alloc_cache_once(pool);
-	if (!pool->destroy_cnt++ && pool->dma_map) {
+	if (pool->destroy_cnt++)
+		goto empty_ring;
+
+	if (pool->dma_map) {
 		if (pool->dma_sync) {
 			/* Disable page_pool_dma_sync_for_device() */
 			pool->dma_sync = false;
@@ -1178,7 +1182,8 @@ static void page_pool_scrub(struct page_pool *pool)
 			 * if there are no outstanding mapped pages.
 			 */
 			if (dma_dev_need_sync(pool->p.dev) &&
-			    !xa_empty(&pool->dma_mapped))
+			    (!xa_empty(&pool->dma_mapped) ||
+			     (mp_scrub && page_pool_inflight(pool, false))))
 				synchronize_net();
 		}
 
@@ -1187,6 +1192,11 @@ static void page_pool_scrub(struct page_pool *pool)
 			__page_pool_unmap_netmem_dma(pool, page_to_netmem((struct page *)ptr));
 	}
 
+	/* Let the provider unmap what it mapped for the device */
+	if (mp_scrub)
+		pool->mp_ops->scrub(pool);
+
+empty_ring:
 	/* No more consumers should exist, but producers could still
 	 * be in-flight.
 	 */
-- 
2.56.1.987.g2ec0ab4260-goog


