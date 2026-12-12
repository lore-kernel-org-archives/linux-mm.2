Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 00ACA606A33A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 01:11:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GC79MnXt
Received: by kanga.kvack.org (Postfix)
	id F22AE6B05B2; Fri, 11 Dec 2026 20:11:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ED37B6B05B3; Fri, 11 Dec 2026 20:11:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DE8DE6B05B4; Fri, 11 Dec 2026 20:11:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A9D8A6B05B2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:11:45 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 1AE761C4620
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:11:45 +0000 (UTC)
X-FDA: 85533553770.15.6A5C52F
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by imf31.hostedemail.com (Postfix) with ESMTP id 7145C20009
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:11:43 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=GC79MnXt;
	spf=pass (imf31.hostedemail.com: domain of 3Tp8cawsKCF8K7J7KDRI7QFDLLDIB.9LJIFKRU-JJHS79H.LOD@flex--namangulati.bounces.google.com designates 209.85.219.69 as permitted sender) smtp.mailfrom=3Tp8cawsKCF8K7J7KDRI7QFDLLDIB.9LJIFKRU-JJHS79H.LOD@flex--namangulati.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797037903;
	b=sAq7NF6cKQdx1jZP7rct/rL09o5GUhhy3wIh57CE1On3gWV33sAUAPViW7DX1iIk37CiHw
	yDxrIoKGgsxd0wayTm8jFjFAQv1lTMa7XGdiSL2SPZsosEa7NYPO4NfK3qgTecEoZu/j4i
	Ly8U8xCuIiVpTse2WKlRGao5gstv7sM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797037903;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fGgPLiiyY4P9k4ziQux1u3gg78ItHqMo3/7Wat+PsU4=;
	b=PfEx2UvHB16kzUQC3bHGakwofUt0HgC2ICt/TW2YSsOP2fufU9Tm1Sc5xDWUpQABR3MdfP
	StTvVib/NmSmvBUhcXVpT7k/NHSboYBrVRZR/AGq8kz/Yq8zS1cm/wiHwZsTbwtDuHGo9d
	QvfR2THu75fzSFujwLXkZXkDFBE4N2Y=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=GC79MnXt;
	spf=pass (imf31.hostedemail.com: domain of 3Tp8cawsKCF8K7J7KDRI7QFDLLDIB.9LJIFKRU-JJHS79H.LOD@flex--namangulati.bounces.google.com designates 209.85.219.69 as permitted sender) smtp.mailfrom=3Tp8cawsKCF8K7J7KDRI7QFDLLDIB.9LJIFKRU-JJHS79H.LOD@flex--namangulati.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-91c6c1e082bso18921506d6.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:11:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797037903; x=1797642703; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fGgPLiiyY4P9k4ziQux1u3gg78ItHqMo3/7Wat+PsU4=;
        b=GC79MnXtPcfcaCaQT7n92urJJI8xy0w9qMNuZWXUmSLe5DCssIbygUQ6QlenAEmT+A
         HFVglcTcJ0XlIoFlMSspHOy2sDR/pu0Yqyb7i4P2T3VjdJe8iZ2+2OBMwz3dYjVWvK9s
         zkhR4+r9ENXKKAqslzFzxdBGePIRabyBLblNJ5QjucZ+QvJVcZQYIkjprWpJuHk0Qike
         z4eLTce86o32mFqjVxWrCujHshJ9uqLG0WkQikWGDiMyAhDTMClX7efkmMos9nGqDDmO
         DlF/ru5NFk6vImRxHAs3yQjbbq1lxn9IcQXQI9+3suInfMRNkdSeKHDbiwvP6dBggWwd
         0VGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037903; x=1797642703;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fGgPLiiyY4P9k4ziQux1u3gg78ItHqMo3/7Wat+PsU4=;
        b=QYJri7Gok1/Sm9pm32tfQ5MLEL3+iXoAkYSjVp9F/WWbOpcdg6Wws2Qh1tWeAYzFJv
         vKJv8NmoI2t7X5rJwkrRh84ihnZ4TjPiVjD800341DXGWOaaFR47MyEXzIEYqrSd0pK7
         IPtNj2zlUDuxc8Upn8NaHPAudoHmrVVI6UAark8J3E3eeJhozDqpel39AOoU8dBATEwR
         50N1x4TOTcVOB5kxboTNR9mIV56tURRgab/dXftBUuz4Z339XspH3BeSipFoJ0UsD7VI
         XeIPzXd70EpqAAfc+6z/XXF8ry/J0yvhAsd0nOjV57KzjODC11wULZ82cC5CC/4PXNeB
         giqQ==
X-Gm-Message-State: AB4q+uH5B8JhGcZR6VuxtKL+LFV5XuwcWWciurvDplx3bRrFcxo3liXH
	OSEGKDmM0tXrRHEvZFNYmJS5jSSz+zRdWO+VIdcaWUI5MJfCkWv3ftEC3Bs3G5xXir+oMc4ONn1
	TVcNbv3oxycd9JK+/YOtF0mvU1w==
X-Received: from qvop8.prod.google.com ([2002:a0c:fac8:0:b0:921:b58f:f76e])
 (user=namangulati job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:c2b:b0:921:d0e:3980 with SMTP id 6a1803df08f44-923f3dd09e7mr17392376d6.13.1797037902445;
 Fri, 11 Dec 2026 17:11:42 -0800 (PST)
Date: Sat, 12 Dec 2026 01:08:03 +0000
In-Reply-To: <20261212010810.3436586-1-namangulati@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261212010810.3436586-1-namangulati@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212010810.3436586-2-namangulati@google.com>
Subject: [RFC net-next 1/8] net: page_pool: support readable memory providers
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
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 7145C20009
X-Stat-Signature: 4gong5rysrcg4bqxhkpffi89gsrszuh8
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797037903-249947
X-HE-Meta: U2FsdGVkX1+GvhvCbJjWm7lDz5bmnlqdM9laibirSYKNOLzBJwPZGdJtzUsiGUDejq6nB2vXKTYQF7ZDV2qBb+/wl4A4Biyn/DKDTaOW2Lpwcx4Bk77AM1VLWQv0Xogl3uf8L2EcMkSFx33KEdMkVPGHwkkVDsjnnFQgCa0WxC6hUkMc2wWoC1VQPsow8+f48li4KKuCuxaoyB5EDWL7fO3WAB/znWPK1AL8nbDt1wRJr0zuURDBYgpPyiqU/kjiwhXaL++gA0Vj9hnuWZJrJFqi8DJE4Hvm92cV/03p7lyNK1fzdpwLTRh16hZXA9Nx1G2YkEpMleTrNQgwqF3hfwnZVi8oHe/jiX370ldXC3JAFXKPqa7UL+TZjeB9zTy/3RIVmze0My9l/KHKO1DhVeRhTJ2fmbufoRf0rGugfx+2Vu4xJjAjecsPtjqQO4jDrrLk2qgJvsjIaGSvqTYYsX+7vekSe2+HwPDp5i72tZpFC7CWQ22NQKdgJ2A2dB3VzNt4PSW3XuAGZzf/GPzkOg7zxBwlkRYv9ml9UTrl3QK28PI3/poiRnZ56rFJ4RPbpJhB5DWjuamvrPtqviqF9pcpM+wRezEFVWWJr0xz0BuYewPs1+jUSKhGvpz2g+Tf/rxARdlYh6yw2j/pq5hIALJyIb5pk6m1Spaiz6oT5YxPZdHVld6RYmUvfYh6NhLy/LT6ZXS37hZr7PctZBejNHYGwJ4GDEVIlk9QiH7e5snxrka5d3pvOi4ZLsHq+hX7KqERjtL2JzI8d79ym8XstpMi00aJ9FOTMXKEi8Hv/lNY+ILYIwTnHo9EN2q6hQzN9Ar9I6e/IenqGLw3Ds9wHsTQkzVL+kDx33YLJd3SQZKkjH4de0F5Gm3d/v1/Xav7silG0q6LPwNPv6JGK096jZ5NDbnlW4f8LZ11I0Ec64WJKKDeziEq0oEgbilD3eySHtC7skDkpsOfLnz2pM4
 +iLWecVC
 +X1Dw+aJGav3TQbmxkyXWh9catRGYOFjtKW6jEGNh8rK+JEWRuthNdViMYanU63pAdpulSgIliXK8DSneA5nWagKREaaJVCV4CuCL92ASmS/ZWp30aBLojUiaM3UqRi9k5pl45e6Lxbe0hlwdC9/3hIizDvoEqB7FF/YCKnS5mxvTv1OKHYu/ovRd4TIEC7YczPS1XOF1pxIjQttWVaHUNbTjkWiKv3Gwjtd+KVunyHWq6LKsdI1am87SNJm2yPCy3Gwz8C+EHRX8d/Za1Zr6k0mNfehJPhs0kyVX4h+BKewYhIqkNlb/4hGlDoNMGBcTWpH1pykbLBdvfHNuKGFRhooJ9aLGYEAzza73CBGTyHO7ClPcZnm5swrslDfSOjL1k7BbEoovaq6RNzVgWAMVpH1a32mzsEY0NnPiPpEO/UjSRW2w7gftW0FltnUlYolgQeTN1YzAbZpIGlZsQ/R23j+Yv+vwalACkpP4SryFUhTk42tTXhNVR7WoQ1CwLOlPyv6gJdXF4mCvUhkoBzi0Sq5kqWTDRm9AWlzJocrGNf92sNhVaNcLhc22pZjffFZOIuHqIGBO5JS1IUh2uWtYSNeKUznpcKDQtdCJXiBjAKG4XA8wwkZS2wkFFnvzvobnAZCulGEZakntyOKdfX28PYn65NQTqap0SIYnownJUfIPUfWYUvRIIo4U6eMUBP75EwDllVhTDisGaZvOXI+gugNNYfngFYXOmyvKREUHKRekRGrstJrxv9c60p5WUIscpZdza5jyAIO9p2/63tOk7aFS76GvXzvg0300yDdQtuvAq7sEsbfATok8MjKjdDTEIR5IV8MlwOo9SNSVggL3E8KN5m+ctGIuokvY
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Memory providers so far hand out net_iovs that the kernel cannot read,
and page_pool treats any provider as unreadable: page_pool_is_unreadable()
returns true as soon as the pool has one. A provider could also serve
ordinary pages that it maps for the device in its own way, for example
from larger mappings, and drivers should treat those pages like any other.

Add a readable bitfield to struct page_pool that a memory provider sets
when it hands out ordinary readable pages.

netif_rxq_has_unreadable_mp() is left as it is: it looks at the provider
installed on rxq->mp_params, where only unreadable user-space providers
are installed.

Nothing changes for the existing providers, which are all installed on
rxq->mp_params and leave pool->readable unset.

Signed-off-by: Naman Gulati <namangulati@google.com>
---
 include/net/page_pool/helpers.h | 10 +++++-----
 include/net/page_pool/types.h   |  1 +
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/include/net/page_pool/helpers.h b/include/net/page_pool/helpers.h
index 28635ce9454e8..ffaf1decc144c 100644
--- a/include/net/page_pool/helpers.h
+++ b/include/net/page_pool/helpers.h
@@ -510,16 +510,16 @@ static inline void page_pool_nid_changed(struct page_pool *pool, int new_nid)
  * @pool: queried page pool
  *
  * Check if page pool will return buffers which are unreadable to the CPU /
- * kernel. This will only be the case if user space bound a memory provider (mp)
- * which returns unreadable memory to the queue served by the page pool.
- * If %PP_FLAG_ALLOW_UNREADABLE_NETMEM was set but there is no mp bound
- * this helper will return false. See also netif_rxq_has_unreadable_mp().
+ * kernel. This is only the case when the pool uses a memory provider (mp)
+ * whose memory is not readable by the kernel. A readable memory provider, or
+ * %PP_FLAG_ALLOW_UNREADABLE_NETMEM with no mp bound, will return false.
+ * See also netif_rxq_has_unreadable_mp().
  *
  * Return: true if memory allocated by the page pool may be unreadable
  */
 static inline bool page_pool_is_unreadable(struct page_pool *pool)
 {
-	return !!pool->mp_ops;
+	return pool->mp_ops && !pool->readable;
 }
 
 #endif /* _NET_PAGE_POOL_HELPERS_H */
diff --git a/include/net/page_pool/types.h b/include/net/page_pool/types.h
index 6d543076a0c0b..00a6be5dec9c0 100644
--- a/include/net/page_pool/types.h
+++ b/include/net/page_pool/types.h
@@ -183,6 +183,7 @@ struct page_pool {
 	bool dma_map:1;			/* Perform DMA mapping */
 	bool dma_sync:1;		/* Perform DMA sync for device */
 	bool dma_sync_for_cpu:1;	/* Perform DMA sync for cpu */
+	bool readable:1;		/* Provider returns readable netmems */
 #ifdef CONFIG_PAGE_POOL_STATS
 	bool system:1;			/* This is a global percpu pool */
 #endif
-- 
2.56.1.987.g2ec0ab4260-goog


