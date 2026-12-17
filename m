Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0079606A324
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 04:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VzGQ81xi
Received: by kanga.kvack.org (Postfix)
	id 4ED226B05C3; Wed, 16 Dec 2026 23:43:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 49E076B05C4; Wed, 16 Dec 2026 23:43:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 33DBC6B05C5; Wed, 16 Dec 2026 23:43:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0B8AF6B05C3
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 23:43:24 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 81E2C1401D6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:43:23 +0000 (UTC)
X-FDA: 85552231086.24.F8A35DC
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf15.hostedemail.com (Postfix) with ESMTP id 4C6DDA0007
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:43:21 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=VzGQ81xi;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf15.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797482601;
	b=eouZPYAs9GBynEAHeMB4vziLnLZzrr2jmqUr/OUtP1gn1el2kQ5Yf2+h5LsVGmzB52Y3WA
	SvuyCcdifKnK5RHzP0dzizYeaLdh0vtLZLa2ZBgqRVkEtjEGY2HUWIhtgoJMtPdGKRxyHM
	tGyp+0Qkaemffwm1DMxISb/pp/uMzZA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797482601;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sIcZEKLS8A4qYWH+Nvm+atiY3+xflz0SkGHt2VcqoF0=;
	b=S/28QPlUbqwbVyYJr97+/S82MXKtdM5Y20WGFv/+7rJ0RgcDiLHuGmhOKAKaQapfPWYZae
	GEI4Ac7dT3FQSMq6vNYQaIaV8LC8wnbSy6LNbZv9oiy8ckhlv7xrrpylTyrKTwI1iVMXGm
	qRIhhmFZ4ppjyV+OeqK6Nd3QPM0LSss=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=VzGQ81xi;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf15.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797482600;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sIcZEKLS8A4qYWH+Nvm+atiY3+xflz0SkGHt2VcqoF0=;
	b=VzGQ81xioIU/j0+l31PEwbzp6+Z3we8WR8HxJCAF6fg/BqM6OvX0F+qtfoFBF6M/UZT1P/
	rCvojlxjo6bgFfrEpkW9jw0kDVtn9joQbthw6/Yoyp/Py5EbLjZKVxbeu5XK85uDVmvuzl
	vihYPpmKTEj/VgOyeJrXA5VYaBHClp8=
Received: from mail-lf1-f69.google.com (mail-lf1-f69.google.com
 [209.85.167.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-661-U1a87l85O3O7CiNmBmzBxQ-1; Thu, 17 Dec 2026 04:43:16 +0000
X-MC-Unique: U1a87l85O3O7CiNmBmzBxQ-1
X-Mimecast-MFC-AGG-ID: U1a87l85O3O7CiNmBmzBxQ_1797482595
Received: by mail-lf1-f69.google.com with SMTP id 2adb3069b0e04-5c3b24a8b89so83279e87.2
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:43:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482595; x=1798087395;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sIcZEKLS8A4qYWH+Nvm+atiY3+xflz0SkGHt2VcqoF0=;
        b=fiho26pwzIsxWRfEXctT2SlYjuTq7W3emVb0ovmuNkK0r5Ov/A77lFmyAqYpkHJygc
         4VvZJXo5T5NTx7V29y+M4BnRvMcQoHowr84ShnvfjVCeK6eJv6QMC3OfKst8VB8dmX7v
         VT3cglj1XMI/2MxeDqYmzHY44VTDx+TruQD2Wg+8Ri1Bhbwrieg8Bul+qGSfjPg5aHKT
         ZOP7EYrHk46M3gI8wy4398tJhLp3czX+KoX54Py/kVICxp4SAttl7Qtw5nR4u1AoxXY9
         G3zzhpp/Lp8xsbDHqR28kHOfILh9ZvfD/T4MjFqYCfhgAq82RD5njpx5ed00NmuboA6v
         kDCA==
X-Gm-Message-State: AB4q+uH/SEnT9nL6ajyrnKm457L9rJsozQCfXO/L18XLCSvD1RMhgOee
	r3WfJcLDAZcm9DSGQD61cfoyW4vZ5B1nN/FoX/MQliE+XgNTZ8zW8Uzqh2B+rfLu2ckilmjnl/y
	eNgFrjAjdmB4AKLD1ezy3Ci/bD+sQA9ZC7P2mr1nMVUfjjZQbwZ3uNFCllwO+FQEGjGa5VOnhH4
	Wc+C4iRKWlvRtTu2ON563qgN1Vvp8224e5NbcCuA==
X-Gm-Gg: AZFdTZdLp5Adlt2o5LPtXJOEH3TAVkOQWYEP5BP1s9D06Iv3Kbph9cuMRGrtH65vz0x
	biCqwIVPWsc7+jX6vQd626UNkqyLnxDDwPHJjijTHcmLkcpmhwWj6imgoac4ocPhRE7Df14zMVi
	8quZSaXOMrjSCtLEqEhdSMzRna27+PbiFt2Ubt8aV/XBo90DHigWuPM3wchnWuu/9BbqVOPP024
	bxXt+FK7BgqXB5c76sMRUqYmIKaZS04AoI7hiXqrTJ2yId5qrjsxRBbXlIiL+RVbHntxwR7csZR
	JSCqbHhdqZZ+vAF87wvCiFZpUv4jUauQBzSm9TEfP/MJSuzT1a2f6mC96RIeiD77iBlsm/J7XfT
	h3NlS15zamE7ezUNUr1PAcrweGus+3DlfHU3ophXcujM6yiwLLfCQYm9MS1hv+4jYGUmjEFuPU+
	7d67qy
X-Received: by 2002:a05:6512:b98:b0:5c3:3776:a345 with SMTP id 2adb3069b0e04-5c55af1f37dmr188711e87.61.1797482595181;
        Wed, 16 Dec 2026 20:43:15 -0800 (PST)
X-Received: by 2002:a05:6512:b98:b0:5c3:3776:a345 with SMTP id 2adb3069b0e04-5c55af1f37dmr188684e87.61.1797482594615;
        Wed, 16 Dec 2026 20:43:14 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.43.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:43:13 -0800 (PST)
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
	Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH v19 12/19] selftests/mm: hmm-tests: read through a second mirror after fault back
Date: Thu, 17 Dec 2026 06:42:01 +0200
Message-ID: <20261217044208.3464597-13-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: p3P-Hd1_icbAhvUCnSDzXi83dDooM_hAcLr8aKWz3BE_1797482595
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4C6DDA0007
X-Stat-Signature: n35t17pzqk839uekr9qrexxhct4g81hc
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797482601-28123
X-HE-Meta: U2FsdGVkX1+G6V69E7GDLXcOUlXwINkeG+UjBQSDGFqqcipupAyYy1zEMLnZ3OkeiZfjpeNX09j+XBQK2NA0Gw/5GUPt16KK2g4ugCekC50pmA1jwc/btBXmUZcWgDrVPVnEdVGuTQIH26FS3aKLa9GPTEG1Jo6osVcejkwgFtY8zE81c1bxQLoi8IAj6i8PYDSEYsz8wqzFlqipZ5ixvg+n9sTHMJxL08qwKp/L+weJyyIX6CsOs5OYxFyyyngvjXeSkv8M8+voqmKkZ2GNsGSMZC3FOb/JNiWMY1hOLygPuTlf1HZvlNgSfRTR9VDOLL74TwJ/L96T2HFVJOIX4ISgF7Trfl0cWCKZ+cT17Chmmafla1WOo+kruomd2v6BTkLXlPviL750LbZ/Q0iXYJHZLNgjhrVwmBA1n4arp1IjyxXu+YPu8kWA3/oCbWTvk+wJk0+CJPzlGrH6msUrY1o2sDH914yvDpBlISXtY500nexpTPmq3J353pLhz7DKVWqjlG0PG2AB756/VXrTth3ulEy1dJWy8g978g6lGaldjwefLeFVqxuLBY+AFZynco+pFb1AJw5ciMUNt8NQtJ90GBNIyGtNQzdzQFY35Zm+zRmr3faXLE+KPNJuj5Flini2AWNasYm2/JZJJFeAIM3rhHJFyc0OEOqgjjkyp3XEjGtoeeyHcXLEEVzSolA3XHDg1kH+3cA1k29widBEOmM/RxVS8f5vKdzcC7NzNwrVG3QWqUbY+LZDo6LWT+ahTwPaQjRCBpfhyPIPimC1raTg/BWKX5y6JOUmabHeggOECGq7cWsaVm4iOqKFFGwtyb5JeDiwSgHEIbhkmuTw2fpp9varf16qUpmhUTdAKCelkZ4ZkQTkUiED2H90KNFxFoMVxIVhhYkoVTf776beeLL9UrXOcFB+PWjyXVMRbNHCH+y60wY42fl/cXk+EDFYTJxxphl+4RCXXhe6Om5
 2O8vrsQZ
 D6V1pK72Hzjb8q9MV2bzmpdFx0504Pkvj+r5Q77RAJdLM1hGGf885tDKETMPEwj4WQhdD/aIejo1ks0JwTNrqbAlMtgigGQ2Ljx6I1HrKqfwqwJxQ9zlXds9cB97QjpENVHU2Q2UYtC1P6uJXsM7lozN2BlQq/94ga0mqf/WNjzlmdnFu4/MWKlxzQbI6wSv5lo6rhAR+dE4hOCBNE2S1DSP8vG1SuVRZV33Qf6JBu7uMa7trtKuf8wM0Wd6NOM73NLnLyUBgfWURChXkt2XbW7p9kRaYQjoGJ701Kay9aa4fhto3mOwuS2in3qB2vKZK4GmVZ5rIiE00GhmmPDtQ5ppaqMPFmFJKu7k7KkziE56UuVuma8srOEif648GDAbEBZoRwiQUNC1nEukcoqH3rBgs6tz+oet9udZ9ZIy3u+CeFdgSi9TLhjOQm79yGlA3nFJs3lcqmYDoUcE71ucRdCkfHvyrDqnd4mAUludAdmy127bhd/Q6quTWmoM55VpvIn9nR9hUmNuCwQEsQ6NyHPhzmzZLbcAbLXVI2Jqwr+kuV4NE6fs15NVyynRL11qACHa+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mika Penttilä <mpenttil@redhat.com>

Migrate pages to device memory through the fixture's mirror, read them
through a second open of the device, fault them back from the CPU and
change them, then read again through the second mirror. It has to
fault the pages again and see the new data, not keep the backing pages
of the device memory that was freed.

Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 tools/testing/selftests/mm/hmm-tests.c | 59 ++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)

diff --git a/tools/testing/selftests/mm/hmm-tests.c b/tools/testing/selftests/mm/hmm-tests.c
index e5f273ca84c1..6f2b1950376e 100644
--- a/tools/testing/selftests/mm/hmm-tests.c
+++ b/tools/testing/selftests/mm/hmm-tests.c
@@ -937,6 +937,65 @@ TEST_F(hmm, migrate)
 	hmm_buffer_free(buffer);
 }
 
+/*
+ * A second open of the device is a second mirror. After reading device
+ * private pages migrated by the first one, it must not keep their backing
+ * pages once the CPU faults the pages back: it has to fault them again.
+ */
+TEST_F(hmm, migrate_second_fd)
+{
+	struct hmm_buffer *buffer;
+	unsigned long npages;
+	unsigned long size;
+	unsigned long i;
+	int *ptr;
+	int fd2;
+	int ret;
+
+	if (hmm_is_coherent_type(variant->device_number))
+		SKIP(return, "CPU accesses don't migrate device coherent pages back");
+
+	npages = 4;
+	size = npages << self->page_shift;
+
+	buffer = hmm_buffer_alloc(size, size,
+				  PROT_READ | PROT_WRITE,
+				  MAP_PRIVATE | MAP_ANONYMOUS, -1);
+	ASSERT_NE(buffer, NULL);
+
+	for (i = 0, ptr = buffer->ptr; i < size / sizeof(*ptr); ++i)
+		ptr[i] = i;
+
+	/* Migrate to device memory through the first mirror. */
+	ret = hmm_migrate_sys_to_dev(self->fd, buffer, npages);
+	ASSERT_EQ(ret, 0);
+	ASSERT_EQ(buffer->cpages, npages);
+
+	/* Read the device private pages through a second mirror. */
+	fd2 = hmm_open(variant->device_number);
+	ASSERT_GE(fd2, 0);
+	ret = hmm_dmirror_cmd(fd2, HMM_DMIRROR_READ, buffer, npages);
+	ASSERT_EQ(ret, 0);
+	ASSERT_EQ(buffer->cpages, npages);
+	for (i = 0, ptr = buffer->mirror; i < size / sizeof(*ptr); ++i)
+		ASSERT_EQ(ptr[i], i);
+
+	/* Fault the pages back to system memory and change them. */
+	for (i = 0, ptr = buffer->ptr; i < size / sizeof(*ptr); ++i)
+		ptr[i] = -i;
+
+	/* The second mirror must fault again and see the new data. */
+	ret = hmm_dmirror_cmd(fd2, HMM_DMIRROR_READ, buffer, npages);
+	ASSERT_EQ(ret, 0);
+	ASSERT_EQ(buffer->cpages, npages);
+	ASSERT_EQ(buffer->faults, 1);
+	for (i = 0, ptr = buffer->mirror; i < size / sizeof(*ptr); ++i)
+		ASSERT_EQ(ptr[i], -i);
+
+	ASSERT_EQ(close(fd2), 0);
+	hmm_buffer_free(buffer);
+}
+
 /*
  * Migrate private file memory to device private memory.
  */
-- 
2.55.0


