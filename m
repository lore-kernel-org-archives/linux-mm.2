Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9E6BE606A334
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 04:56:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QaWmemhI
Received: by kanga.kvack.org (Postfix)
	id AA45F6B05B3; Mon, 30 Nov 2026 23:56:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A2D6A6B05B4; Mon, 30 Nov 2026 23:56:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 859A76B05B5; Mon, 30 Nov 2026 23:56:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5A7F76B05B3
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 23:56:00 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C3F96160D55
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:55:59 +0000 (UTC)
X-FDA: 85494202038.28.F778F16
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf25.hostedemail.com (Postfix) with ESMTP id 53F08A000E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:55:57 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=QaWmemhI;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf25.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796100957;
	b=Wsz78wSIc2WfbFPPjvztDH0BE6TnYinIRm16L2TOgSQva0kHbUYfcU0wtuSLNTchvQc4fV
	p0Lh1SzhfaWELk6cNN3G9W3Pv5gHWA0KybSAuVbNiRjxOtT0NbPkTIJYOJzNUhDTlSQ2Z1
	C2aB/XqYdWMfwg7vJZfv7xI8tC5L3L8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796100957;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oxeQ7ppGYBKjK5meXlEqKGqekI9iSYV6fmFE9Pb4Uvo=;
	b=73n33f61+HHzSjSd6V42f6Ytjqq3BIC9LoIqjyQObDdsj76bznP86cafsUtazxv7XE0rLO
	OfbUxo1+YdWbz6xn02pnxxrhKTYvFaHoU5GNbsXrgF9XAOlrtwFdhL4eqMQll4Uwu8TAmo
	vBy772NMXQm84Xxlr3VgQ78dMGVUMGE=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=QaWmemhI;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf25.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796100957;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oxeQ7ppGYBKjK5meXlEqKGqekI9iSYV6fmFE9Pb4Uvo=;
	b=QaWmemhI94kQ+9K01BzFKtBxkGV4rg5HKWvDb70+EterTZyfhGqQoaD9Vn9Fn2SHexsFAX
	GtOO/aHwaAt6oov/5+Xr3xntJ8bHfpMu64D2uxdhffKtGtgi5vmIVuy+PyikzAsueKkGkW
	+5UcWFeftk0oQCPrR3VqjkVmS62KCgw=
X-MC-Rep: binary re single
Received: from mail-lj1-f198.google.com (mail-lj1-f198.google.com
 [209.85.208.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-613-w2tzedNxMk6sFf5lPiYffg-1; Tue, 1 Dec 2026 04:55:54 +0000
X-MC-Unique: w2tzedNxMk6sFf5lPiYffg-1
X-Mimecast-MFC-AGG-ID: w2tzedNxMk6sFf5lPiYffg_1796100953
Received: by mail-lj1-f198.google.com with SMTP id 38308e7fff4ca-3ad00533aa8so21626971fa.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:55:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100953; x=1796705753;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oxeQ7ppGYBKjK5meXlEqKGqekI9iSYV6fmFE9Pb4Uvo=;
        b=U8H54MRmnD0OZztvVq4DNZ7mOGzuVtUIn7WEVdKEmy/EouX4Zb57d8OYYF3P025Gjz
         uc8/oM/FQyvQxvtgSgjcakczDWsSmoBQL+lencqqn0gEj5Uf3OzQndK4dTQymYC//HUo
         /e5ygNKvmduGXmQs+YwseCcggFwOuGmM/RvCQRC5Dl9XERxvCGkBAhVWJkMqOlGJ2XKb
         RHoSNW/6mQN1+mwsV94tF+6tidktrnRAfgkuOAariH2+41CCLS8GFNPDY7RL9O0nE/WY
         c5IR6xCvFLF2L3IKn6YNXGJrVmU485YW1o9gt3iwY6oWM2Cqnhk3yzZqQNrxGoTfvrXy
         tO6g==
X-Gm-Message-State: APuU4Z9FaJ7VNblDhC3WsF7LTU2GHQ20wQalR09Z+XAcu6MIb54JoQ8l
	2mhQvezDwH01h2a7pZ0EpgWbVZDNID0zSOVsy2JTXyup1YKGzPHVKVAHsA7wOptiAD815dkt5Y2
	OOl8gK/qYjLj2X6L23i1iG67DofRbpmPdvElsIB9u5bJZEQd2MmtAHzbafe3oJ4jwaVrvk3JjwI
	Baunxt8TZEfXANuDvSTbGReisKSZveRgoaZTCwuw==
X-Gm-Gg: AZFdTZeBRvjbwzB6ilL8deRdI1OJwW/ROAbKHvfdxvFLc3LD4SbQVunUHp7LJdE2RNL
	u8raXdfuqpeWUMHxFs9qG3ZpiHFV32mLaM4wjdNZcAj3/V071bll4p9LCnM0ICHDX5VoOwBJ6Rr
	8yrW7wAGhVQTcZWOcEPNGQERFlZ/p4oftT4qDrVxWpwvSz9RvjAxMgVjp5rq1KNSqEWfQ4TaG6u
	Pw3RXJwCG/nkw0GuiszSdLOQmSKjKSYbQXQDCwTS65x3Id9CkTgqIe7UXpQuiPJgGQMHT7owJYa
	2+I9XxEfEVcfCRArE5bwnQUvozbm5N8yHQ8OsSIpuC/EgzP09w78puBBs3PEkmfzB3+cqPke9iB
	17GK/at+TCEN+fJwsIZ23ALv0KjcfHyeV5j78ILmPa+oRM6oga8jpsQJc69IJWSx13JQ9fA==
X-Received: by 2002:a05:6512:2352:b0:5c3:239d:57aa with SMTP id 2adb3069b0e04-5c3239d5e4dmr7839442e87.37.1796100953341;
        Mon, 30 Nov 2026 20:55:53 -0800 (PST)
X-Received: by 2002:a05:6512:2352:b0:5c3:239d:57aa with SMTP id 2adb3069b0e04-5c3239d5e4dmr7839411e87.37.1796100952807;
        Mon, 30 Nov 2026 20:55:52 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0563casm8668638e87.67.2026.11.30.20.55.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:55:52 -0800 (PST)
From: mpenttil@redhat.com
To: linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Mika=20Penttil=C3=A4?= <mpenttil@redhat.com>,
	David Hildenbrand <david@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Leon Romanovsky <leonro@nvidia.com>,
	Alistair Popple <apopple@nvidia.com>,
	Balbir Singh <balbirs@nvidia.com>,
	Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <shuah@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Vlastimil Babka <vbabka@suse.cz>,
	Suren Baghdasaryan <surenb@google.com>
Subject: [PATCH v18 01/14] mm/Kconfig: changes for migrate on fault for device pages
Date: Tue,  1 Dec 2026 06:55:18 +0200
Message-ID: <20261201045531.3622535-2-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201045531.3622535-1-mpenttil@redhat.com>
References: <20261201045531.3622535-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: NqQsQcjbw9oGQGQZSzBrG9e42gLsbCEai-kpfhUjIJY_1796100953
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: yx5ggfou57hcs17wf4d5oat4p7m1r89p
X-Rspamd-Queue-Id: 53F08A000E
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796100957-987952
X-HE-Meta: U2FsdGVkX1+oxwpUmWtAZW86kIggDWjan08lg9TWOdyQ9yCGlsvurwhD+JBjDqVD1M7jGWz8flZiABWo5+DJStDSrjSr3Uq2tM8iuzPstLFRwuzPQhm29scE2BaYTQpu9NmpYL1o1CK9fsewnnvseV/9oCqyh3Mf22Cu9gNrbtkXjxULclt2os3BBQIiHW9/pIjM7XJ9z8yKnR6twXp75RGq79DZlaqp6kwbo8ct0vnMXWEEjz932tFKPTJwplzc1A59kwO2eQWYOsU98Ola33x2pVRADPm27UzBGkGPLSdV364Uilw2FfCRQdWnVljHS39nEuWvDLGP8C+3slOnTabB09+HUQ+OEQIuEYfXd/QF5ElpJKKA/PdhTLtkRfHm8QF0rNd8G4cXDTpJj8wArcPLwI6QhdacSAa8K2OnMjeSwP3jo28QrIlzCI/4ta8fyjS+jsatan5onskzPvfGVLGg5mBmsp6Eq9+VW17j+961k4gZIGmEMfcC43oyU+Ur0oDsnbUsdtpRVnOfk6uMyrLuxKuavaXqPfMq7HWXIQmI31XdNFtYB9cjcwJ0pExGK/i2oUPUHhb83qd5fZFVbTi1lbGR3H9SNJMkGbFn6UUJfJNgJxvqQug0FGpPHjb3PPy7vhPhN0+FxMahcV9OYnBhwZlSv2pzyx0OapCby0syVp6IkyRxeZ3sC5/mjbNBv8GbU9nrdEQGN5hbWun0H5O2oLOdSw/9QUwBpPpa51T/iN0YZFQzw4JBh8WDtUkeyqYevs3Wp+Kzh5WadgM7dwXV1PUgevmG2A8YiPpNlHaDo56siM6Yv/GfUwJH2aomEJJROr7z9bWxpERVb8Vk7fa/hJ8zIZBlMWoDYrsB3EfYm/6UtJ+iw8P/AZGEQcDJhNMFCWC7nX7enJTIPn7gwpo2mOQCbADKAzHf+EafGIPjRLNzMMN4L1a3sajyWAaF4tSVAwIHSCDJvw3sdnT
 +lcLDIdG
 bq4XyKRp+B1z0n0P5lv3YNz6jZy7BgDLGo4Ng4mIapfJvf6JhttfAMLnVR8J4y6DuWLP7vDk0MKdU2HatVb07Rz3Sl68G9PpZYhsLE4HEhAdZJW++fYsoHjSBu/7me0aU1E9svjo6xea8LtZb19Xd5MmHAarvfvBPHyrO48cV2laJCSuYDxp1f4QSaFUoZfIlJu+5L0/mh/Mehi5raQuX3+us1gjOXgDrfY89LyjRfCKfgx2lzBotsLQE/wFz7JJtnDimXsYPTIq6nbu62CC6gPIywuNLmiSN2x5buAhT5NBdsa6fw2K3nrMWY7prHbyvOU3KsDF6sLD2RrnAoeheYvmTFmpiMvFNrjXortK+TpVBvxisVw27NLHONolVUatWzmLbzB6OZY8q5GeQYIWhWnqW0TWgLY+Ym8/42m8rHFaICbw4sWgaW2ZStldvcgqObnt/pukiC7UnwrYCmr+SsLLNnWHQs7zdfMUUsWiG00JKMaHQOEQJU+h65MBd4HhJhz6iHNBtkQ6/jRkDTf2oAUgTHc4hlLJVI54qM5VBfYIRdUKr/YYIEAzEoV+Ipj6BFbdJBqB2bv3v1WNh1UAkzuBXliZ9ehe0HAQwIXlFuImAN8U8AhX22a1ZAdDwxtYl2k4r7nN8SjYIFtLrMGqjTrEd9hb/koSE2eQ3fxl6l3Rtt7Gnc/mBu1cf0foy3wgAWho3X8jcIvkYs6Q71+ycUs8tk8d5k0y8MYCQd3Mg1jt70DA11oKVcfHoGssxymjUnlqGCjlZEbg6JJNuO/4TEnNVp7nKAF8PV6PI+lAbfrsneY1c/gcMMgDZD4aEt6Meqyjt
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mika Penttilä <mpenttil@redhat.com>

HMM depends on MMU notifiers. With the unified HMM/migrate_device
page table walk migrate_device needs HMM enabled.
Enable them explicitly to avoid breaking random configs.

Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@suse.cz>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Acked-by: Balbir Singh <balbirs@nvidia.com>
---
 mm/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/Kconfig b/mm/Kconfig
index afff1b25b543..6fa03655b575 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -682,6 +682,7 @@ config MIGRATION
 
 config DEVICE_MIGRATION
 	def_bool MIGRATION && ZONE_DEVICE
+	select HMM_MIRROR
 
 config ARCH_ENABLE_HUGEPAGE_MIGRATION
 	bool
-- 
2.55.0


