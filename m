Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1304F606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 03:34:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=bHWyDuw8
Received: by kanga.kvack.org (Postfix)
	id 147FC6B00EF; Sat, 12 Dec 2026 22:34:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0F9E66B05B1; Sat, 12 Dec 2026 22:34:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F29116B05B2; Sat, 12 Dec 2026 22:34:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C25096B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 22:34:21 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id BB315A8C03
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 03:34:19 +0000 (UTC)
X-FDA: 85537541838.15.83E6E63
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	by imf10.hostedemail.com (Postfix) with ESMTP id 04BDAC0002
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 03:34:16 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=bHWyDuw8;
	spf=pass (imf10.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.215.182 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797132858;
	b=vzMexQGV3KARluxXX2xbs6t/ysrDLFS4Bl+HetD0l4d6SV/GhfSChdeEyhqbd+i2+rd1pL
	aLrcy37VrbyqZGSHf9q1/oh3h+zRc4OlFl0f1tZ/RX7ll8TNaN6Wkl5sAUn2lBzFhqYMwv
	8h/sDvNXv8tTMJINBtfNZxz+utINI1M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797132858;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7RLSRfcFKu6bei6NcbOyelgvjXPjPhJcEGW2n+io4z8=;
	b=tu0uHC3ybl0yWaQYvF+MwWVGd9TyXk2Z503nikl7RxTff9ag1k6tLSKArDs2cWiNrYZMxP
	PNISzl8JAIMJVTkYD+XpmZrTvpkFwlPWFdMN5LVjN7mh7Bnpy/JcurzF0e1Ut1Su4QiQxX
	4ei/6teF7qiVfcU4DehjcuHVmBo2rKI=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=bHWyDuw8;
	spf=pass (imf10.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.215.182 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso1464139a12.0
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 19:34:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797132855; x=1797737655; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7RLSRfcFKu6bei6NcbOyelgvjXPjPhJcEGW2n+io4z8=;
        b=bHWyDuw8mjDNQuUXxJCyoAFqOkKJ7TUFz5MEa/2hGirwj9m5HWnzhAtUqOppCrNY1h
         2Ima00YBGm/1wFK0qIKvCDTs6RIP5r90sN3lVNLnovvcW1IzGNTZQfC4RLJfKw/8Y1o7
         tFT09fiVditM+j6Q37gfZWE/IEFp4n/ydC0HY3ZMHW24Klkr4NuOX4xMiBoJYlSbdXcN
         iXwOSETQoRJSZdLehxbl9uMoTJtP3c2VwNg8vNxG4OkPHmYMukyQxkDcAMcsQzmbPgmS
         wRHEiw6Mvgg2Zh9+kfYY0/QysFhh70TTaLUCU2p7/nf2aT+XTyt4sO8bJmX5i9TnEEmr
         ff5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797132855; x=1797737655;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7RLSRfcFKu6bei6NcbOyelgvjXPjPhJcEGW2n+io4z8=;
        b=ILUsRPA38ejXSAMjFz6zmYXqBUiGijNOGM8IbI5mPyy3+5vydlqa4NmmuAS0jCmTAN
         ESM91zPWymiElX1hEvXt1OZ0CPYk7WTSQgKckIrcknfuPjmPZGz44pwfALPcO5WSJVcw
         B3Fw+rsKKOVuIyVVIEBiaXi4Aw95tSv1ev6Aggt0oIm04iAxFEnIPOplwCA7mFvriHg2
         VYcnEhyJ2f/qJYdd4IokTdWDD/946BrQrHJN7IXBmgXFBCRqRTKGdzNK3zG445yg00Xn
         BmjXJph4DDJ4aXyMog5IzTaSDMvkroo55Q2MNg/NFisR+Yf3afPHqxtFqEAe3kD2x31T
         7J4g==
X-Forwarded-Encrypted: i=1; AL+hErGpLosDZNKjpP4X7X9cL3DE5fEYZ7V+mVyq5odFLfOQD6+aWvMec/YfYFFW+zYEOVAi3mGn8vn5Ng==@kvack.org
X-Gm-Message-State: APuU4Z/Lwdorky59dqP+IV9ct7j/ooX0aSpQjHxK17A+T1acDyTrONnS
	UQjeiu3YeZ7AYPzjjCEoPd6hJdsliYstLC2AeymF+7Al7sRt8xsmyDZ84WpEhuSGJvE=
X-Gm-Gg: AZFdTZe5raIgFuoaJ9mozZl9uIgUgRZjep7S+RAsc/vk1mbhblytQ1yJgU9NhkblULK
	i2Avx5vtCL3OqvUm3Z27vxK80ZaFVaCsGlm0UhIrEBPrvGjsp0qjtMYz8NBGqXo7JfiygtSKAyU
	j8uYezIXWHasPSXFIHsJZksjwpY3qKE5sd/wMYjkBvOeFX6QCTeNC1NwByKEFt5RT9HB2jjULns
	HwTrb0IKorOobh3AXxBdbiaWu2tEmIeUJ3l4FgY2qaqCkxBd61GD3hV1F/vbvRxiyTAu3U1tHcj
	rUZy+SFIblSe9FfLGlVa21Kt6D+BA/mVvvAPl5CaY0VxRF8wbbTAVcai+MU5tnw5HFVDwSxoePo
	BQxy+u2djxY7RS4uaJH3UC3dOflupTZRMnnRTbpMzfIhbOllrceX6ztIx0Xr+E1lnjd9Z5t18wt
	eThccKlJdxttRvjoppKnYF5CEov5BQZTAzoacwUFIHKjYIjKYYt84JQbeG01NjbSV8snAoaygbD
	18H6q7XZKq2gPIdFb5SZttnGDfaThs0Oq2gbJGcixSb3dhZDXZIsFeJx3Er0aumg5ciNTSDMJ0P
	+uY1q9AZ8TAODega0tcps4xAYbWO0siWwbxRtMrdbpzn5AWuLQ==
X-Received: by 2002:a05:6300:218f:b0:41c:d3a2:4d9f with SMTP id adf61e73a8af0-4234131c020mr2286578637.32.1797132855327;
        Sat, 12 Dec 2026 19:34:15 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.97])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbcd9dasm311370a12.5.2026.12.12.19.34.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 19:34:14 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>
Cc: linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Luiz Capitulino <luiz.capitulino@linux.dev>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Muchun Song <songmuchun@bytedance.com>,
	stable@vger.kernel.org,
	muchun.song@linux.dev
Subject: [PATCH] s390/mm: fix vmemmap for memory above ident_map_size
Date: Sun, 13 Dec 2026 11:34:05 +0800
Message-ID: <20261213033405.3936029-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210115613.2684136-1-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 04BDAC0002
X-Rspam-User:
X-Stat-Signature: 7akndjmkymw87f5se18tq77nud3rnohx
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797132856-612304
X-HE-Meta: U2FsdGVkX1+QbqWAGJqtgzjk2b3zdJ71PWJV0pMOOCaOn4kZ+duMcZXTtoM3AAl09hW00/V+9vw12vWLj4UdUvY0zovfBS7nqgVBGDxpYb+ZnIwarC1PYkBlxavGt1zOHO0t7T4ZVg8O5nRACDCOowdnEbUNfMVWPdfF+bhhLYqEV1sEhAnk6vRw+e+DkJ5Wx8LTpjYIUVYxhxJFfHf6ZS+llniYa+fX+uUZJMNV4NafWQ8ULVxi2XzyrFcWWZDKAqTuuMJz+yzvFFdKq4+7S9b/vpP1ooqfsGKaycuT3HuqyBOSUvVMSikcMC7vlrNCI003LuVYboZFOd13P2w6apXHjoT5XN6a2Bj+kk8TI0iGfkrCKxz1N9mTnlAUjvfB6+d6zQOJ1GK+qTX6xun7tHYQXO+SR3UfuSUlglbykrWwbYiJWsrGGTI0n7m4R8R+Fl1Ue2c4z+k9tne0A0zlZCcLNiBZQuE3/qMW9zq46rlDPNa2tLxRCaWp0w4RgNX1kiKEqMS1KsMH5QN5I15p3rPS9js5UTCJblDMqyeLpul6+pEcJR+pOKgZ78phKN8S+uOUs+KLcyiqTukibUbfGc8Nzao/2B7BTn0fCbaJ+x0QbuKSWHR6PjuFQtWoTuj6dif5HS0f5s06psPTwOO7ibE1wuxT7srmtBZLdW3fUtDPKCz++QWqB7YkjpmpRr7vknwGpEHst/AVQuvTFXfuPiuWorvnTTn78JhYFilyKy+3RB1qPapBiD+/WSOHbwFfJOgFUyAMI0IVozkBno9r8Y8m2oONWdZlpjwVkXYIN7i5WP2Wj91ImEix6FQT2h6tXMRzX5UDpSBe28bgqXOjzhUNHW8emFi5vJTpQbRI//nTNxuxsOQc2PEPEC9sW1whXcfxKKm9h5lGgIaqkS3U0/7aUPXeX0BzlXkCxxUBOE4NNcW2EAWwRX+kn/MIxGc/AUOlDwREncAc9RkS5AL
 QxIOG/mE
 hLLCartuwP+1DfAnATW/l8XbphWNT3XXEGPtxKn7BqAhMquUBfFsRnDu4L17MSPZR0Md789vE3B+TVcJcjtKEGqhxNGkpfXhiUeuAHmsC4D04kEWbuRVuQB8JQzYbFMusLzFO6CZQh6WQvZnnederBqoQubb2nUbCffullXWnrGIdz3xXqUFnPAylHh7lnOUUszVSosxAyOEthEYFgQVLGYY1j7AwuUewt+EDk32Y6RPXjf6NUrTxx1YRMQ079g72I5ErLpMgjSeZk1NdAzaQe3IupswiX6O+zOiqygPHchYoPPheWm5pFelbBRHs5qDb8flLPkDsIeQZXIlp0Oqi+0f0U9OL1W4ukKnuHF3d2fs6wmhhwDATixnbAwzJuUPAppD9kiodhb2bNrhTmF6OxulRpZnCXnkWYnnnf3pjn+B/OSG7xDOvSNEzZ6YjRf0aJ7/mFf3Ql1ssT6WC++F9ED3U6OTGolSBBHJ1dx3/cCZUD1tMgSbSSX3fZpnvFEOAgqCxnGxVaji/Nj6nhmmFFEf2BYthpi/DwbJwFgWeZUf9RJ0fYJ7ETsxQtBRAFZywVeDsPNim7E5qzbGd+v7RHUHGUf8F10W1voYsX44RpELocJ4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The identity mapping and the vmemmap only cover ident_map_size.  Since
s390 does not define DIRECT_MAP_PHYSMEM_END, the generic fallback of
(1ULL << MAX_PHYSMEM_BITS) - 1 is used instead.  That limit can exceed
ident_map_size, so mhp_range_allowed() may accept and
request_free_mem_region() may allocate physical ranges above it.
vmemmap_populate() and vmemmap_free() then operate on vmemmap addresses
outside the vmemmap area.

Define DIRECT_MAP_PHYSMEM_END as ident_map_size - 1, the highest
physical address for which the kernel can create struct pages, so that
the pluggable range stays within the area covered by the vmemmap.

Fixes: 4ef589dc9b10 ("mm/hmm/devmem: device memory hotplug using ZONE_DEVICE")
Cc: <stable@vger.kernel.org> # afe789b7367a: kaslr: rename physmem_end and PHYSMEM_END to direct_map_physmem_end
Tested-by: Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev>
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 arch/s390/include/asm/page.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/s390/include/asm/page.h b/arch/s390/include/asm/page.h
index 56da819a79e6..32a13d6d4358 100644
--- a/arch/s390/include/asm/page.h
+++ b/arch/s390/include/asm/page.h
@@ -203,6 +203,12 @@ extern struct vm_layout vm_layout;
 #endif
 #define ident_map_size		vm_layout.identity_size
 
+/*
+ * The identity mapping and the vmemmap only cover ident_map_size.  This is
+ * the maximum physical address for which the kernel can create struct pages.
+ */
+#define DIRECT_MAP_PHYSMEM_END (ident_map_size - 1)
+
 static inline unsigned long kaslr_offset(void)
 {
 	return __kaslr_offset;
-- 
2.54.0


