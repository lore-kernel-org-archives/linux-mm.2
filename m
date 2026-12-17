Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E7C86606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 04:44:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z/ZrVE5o
Received: by kanga.kvack.org (Postfix)
	id EAF396B05CA; Wed, 16 Dec 2026 23:43:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E3B4F6B05CB; Wed, 16 Dec 2026 23:43:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D01F46B05CC; Wed, 16 Dec 2026 23:43:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 9B2046B05CA
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 23:43:37 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 8D4ABA01D0
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:43:33 +0000 (UTC)
X-FDA: 85552231506.15.36C6C50
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf23.hostedemail.com (Postfix) with ESMTP id 5E33D14000F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:43:31 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b="Z/ZrVE5o";
	spf=pass (imf23.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797482611;
	b=Pn1qCQw+6QEeM1EVbqCQ7zwx+ElrtzSGElmMoejn6KNSvb7tv3uw90WhUzR794/yjT1Ktt
	nOOIXOga0mx0bE5kEaD+ukRnXOb0a3inXLyI35Y8+4zQP7B3nDj2/wOrn4hW16MUDkBEUb
	c/nx1NM37EKwuQSxcEBnr4tDgR7CK9E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797482611;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tDZH7frQpNaWHXfMH1HahYJ1ov0syomliOxObWx/vXA=;
	b=cjK6GwauOheh5auAOKvm+UxYWhqdkbgqJTeFSC7fTUY5vGz09WwFRMCWsqZ3vlQd8jVub9
	hw3Hx0MhF2t6XIoBrt4x8C6TKZs30Y/S84blHIeA+KI1+QHpyW1/REQYDYsht+DdJ+RvvK
	j7/iV5wEb8ddis4/I05kjSR9Ecj1R8w=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b="Z/ZrVE5o";
	spf=pass (imf23.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797482610;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tDZH7frQpNaWHXfMH1HahYJ1ov0syomliOxObWx/vXA=;
	b=Z/ZrVE5oR+4j4aK9hH1LkiXQu+zvdCmjL0EKA7Q7Nakd6btRac14SvYzQPnVwyzs0gi4IL
	qj4G404C0WOm9xat9ZGORExA9J3m6s6yAjcyqXxs1BMlwhYYpKjWAAStJRzWLqxtJjhX/m
	H1yxIC7i4TcEOxBowOj03ke3fIoeQI4=
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-341-_zIn5yN_O_2H3Y0iI8uyJQ-1; Thu, 17 Dec 2026 04:43:28 +0000
X-MC-Unique: _zIn5yN_O_2H3Y0iI8uyJQ-1
X-Mimecast-MFC-AGG-ID: _zIn5yN_O_2H3Y0iI8uyJQ_1797482607
Received: by mail-lf1-f70.google.com with SMTP id 2adb3069b0e04-5be48f8ead6so97892e87.1
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:43:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482607; x=1798087407;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tDZH7frQpNaWHXfMH1HahYJ1ov0syomliOxObWx/vXA=;
        b=t+qLGVguj+er1NrwvajaFn+y40jZJLC8Dw3RL7v5/2WLcOrgsI5Ex2Csb+/qscoSO9
         y/qVM5PdA5lf5ofzEjQK3zjlTG3pmOYXW00CZLYTbNtgnER9gGjCM8j1a0dCxDXJv8KY
         kP9cUCQED3otbxGsPPQyIEnj2plQfInbfVTs7k958ghIMrYYPlQtBvA/KCZgdanetaob
         bCF2TyZRwHUZGkxhh+R89cp3DYt0WrgoSay7nh/YraQLKPnJSQu+G/sUTpMZEa3pU4p+
         4jSBzAsSODLuWur0dVcIpsmoDHJdOAhiY7qcPkJbTCEODxCUOQ1i2nv/K7Z8DRji4Uug
         QrFQ==
X-Gm-Message-State: AB4q+uFgfGvW1NkQbibV9rQcQMGjLBoAwIwXIQ3yCnKn6esqqIPBM0ci
	KZZ5zXCgL7Hh/t5bOLVpMPFev/RltivztkjDigQix8LfpuTVc1Urv/eAFW8cNeAyuarsIrH0IA3
	uQ0GKK2xc9DbdoqnnQzDqEO010GtBvlQ7BGnjGPVfKsegUA9NK3FSAPGNK5Wan+5bqUELjqE10Z
	WaSKlrP5J23sIUgDp3dJBhTk6cRst7Q7alRdWnhg==
X-Gm-Gg: AZFdTZcef3pr0atve/VlZqEELfD963vPka1BFy2a9ulPsDHDSTBaFXnH1YY8HRwNyqZ
	xpxJxy8QLyXT1c4nzM1Y9OSp5ebYt1Se924lxyenZWyExrWFLZanmO6IPb8Qk96NnpmAhYNaS9n
	lv72r+PscUYPX36fxXDDdjeFlrWaMGjD1HvwU2thy6AVE/dmB5uX8o/DbiOsyOEOhHepqtqBAzK
	ZpVIRZzlUuV5vAwsG7MDfzuQV1u0MtbiU2ceLfd8sCLBUeAO4GZBKbvxnZCCgUAzaVuwuatOEb9
	zPIt6+D1Lt3oQ1ivuYxSy+3fpJOuWZZAo9BGVE5/Px2/Bdc5LGNBYXe8xwmnDdNpVvuXrsKU7Zz
	dUtlmQ/K9QEOoGr+jYSR62ES7oIOtTWue0pqSPjsNP9JphMRCIhQxlBLzz5hfh15zXejxO9OGZ9
	EuhQQJ
X-Received: by 2002:a05:6512:3b94:b0:5c5:4c60:d53c with SMTP id 2adb3069b0e04-5c55ac75b2bmr156196e87.7.1797482607031;
        Wed, 16 Dec 2026 20:43:27 -0800 (PST)
X-Received: by 2002:a05:6512:3b94:b0:5c5:4c60:d53c with SMTP id 2adb3069b0e04-5c55ac75b2bmr156171e87.7.1797482606475;
        Wed, 16 Dec 2026 20:43:26 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.43.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:43:25 -0800 (PST)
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
Subject: [PATCH v19 16/19] drm/nouveau/nvif: keep the pushbuffer clamped on a GPFIFO wait timeout
Date: Thu, 17 Dec 2026 06:42:05 +0200
Message-ID: <20261217044208.3464597-17-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 9oa03ichSCXVNFRk8vEWPELiESlCM2eI6985uuH9b2g_1797482607
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 5E33D14000F
X-Stat-Signature: 6wexdie183o7eed1nx4x1wwkytr6u9ta
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797482611-587327
X-HE-Meta: U2FsdGVkX194N/tWrt+q2dhZ6Z9RXGGhE8L7UEIN6UkgN4kOExk1YZtwJMj+J2tlOggP7YfQMj9h9W//14F/41RDOEosr+mfa9/KXHE/Hsak0oTO/qxGRY9rRoo0JecZyTh8AAAi9eiOHsPGbh47CjwzSvspkG73LW3bfGneOtbl5OwtHFyHF7ITyK3mrzw/HNan1yCaScQSWBHHtc2ryCpQBW5P6Y2PYnl7T8SzY62tNcUyV7ibzHsVa0wOPngIFNd3MbY1PON/XeGZyOe7+6+L0+GRDcsJmdKumrwxmzkpOS6+wShQgct51gC6hGmQfwKa0QCAoffPCI0pLdX18pFN/Se0hZLRgrdberuVNHmh/eI5va/rV8CZ41XJHT4RvrvUv5lhgmLadbS8rBlpk5UOfn1xr1m7mL8C9q3d6Pdko+wSPSF1j2azoYOyI1GvsBTBsu5Iz2okoaFP2DY5yg0HYhJRv0cI38fx4IQHgxBl26aSbA0ugiv0zF+s+TEmJEe5jJRox9a9ERGXRRoIy7UhfWjMVAmlbqkrf2VGk969kO7p0gzGx40MPb2BoZ4uv2VzTiQWI0KnYy51/oikazX77DVH9JwPuB6fH+O3pmcrtYCTM3cQZ+GP3Ei8ZvXkXfkNHqRpN6sFzMEjcQI+VGZvxirzBY25kEAgjuJv0nKHTphRXnKAj/njOPxNJozrk0HgMbPTls4OYUDO9f0dZ/J0IP9PJu3JHYQ53nGVE3XNLxq+rM8ujIEx7PTuteHwCsQunhVGIIMJI5ulvVmZoaHstaRD5/mLSKE0FTPDVog374aJxQhoI0Ha4MVrMbvO6zUe6wPR0stBNFks0aYVH52Vp4SJGnut0C+G/CgvgXuQBo1mHxwVzT9N2Xp1DZa9bmw5pqSnVkTDgq4wWoD9uqW1uC6ZvMjKFBjAuhrxih8HOfo5Z1kXVovGU3BDcOTFJ6FmeeisLdtl7VaV0uV
 qnTBqT1/
 I4ljxEGV2C7HdR8v183NiNLrdplS63JWuotBURfPgIB5Bvvr4RKbqFrDbb2/ydWvVjRdFNOmpu38P11oU2P8GdMHYp+p7zh2XSnPpXsSlHY5Pf7J/dGb1n7+FE3L3vKG3fT9n0B3Z5sZ2/X3ZzMiZ94pKrQgfSX+2lnLRRdTqb+ZO39R2ejBHP/autYAA9PjOiUKx7acfa3ljhVdqMr/sWINjAUfF3OtK6GJX8cwx+v/t3H8lmo3C1qpVKsMUL6zBtwmGjqNRXTXjqfdfmYnlwqN5gh0H5UHmaltNt8DNBDVL1nkZJC/HN7YNcFg7UUX1Jx3X4IeWbcURjUnjkjhBaciySd/74bTbTxLcEIaryUCga7aiE8T84qaYq9+aO0wF2f9BhPFGmX4wSmVXwVmtnZhvqjmrBbL8VA2VwefrTdKaqcJN5D9ys19Myev8XOO1Au8UMX2m0fFSC3BGOY5CPPgKBI/9t9eLxxno5FKqnxchi2v6O5ghlrcfjH+oGlN4vTgeWwM2XjyP1cUdK/v4sbjjwlMhtxcE1f0XFBcxmPUJ75bwsLHG9T3E5+MhqNURYLiCzJdu7ljXXIYQcsVWubGFTzDNpvQO5Gi3
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mika Penttilä <mpenttil@redhat.com>

When the last GPFIFO entry is used, the pushbuffer end is clamped to the
current position, so that the next PUSH_WAIT() comes back to
nvif_chan_gpfifo_wait() and waits for GPFIFO space. That function first
waits for pushbuffer space, which can move the end forward again, and
then for GPFIFO space. If the latter times out, the end stays moved: the
next pushes skip the wait, hit WARN_ON(!chan->gpfifo.free) in the GPFIFO
push and are dropped. Clamp the end again on that timeout.

Fixes: d1fb887a08d8 ("drm/nouveau/nv50-: separate CHANNEL_GPFIFO handling out from CHANNEL_DMA")
Cc: Lyude Paul <lyude@redhat.com>
Cc: Danilo Krummrich <dakr@kernel.org>
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 drivers/gpu/drm/nouveau/nvif/chan.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nvif/chan.c b/drivers/gpu/drm/nouveau/nvif/chan.c
index 80c01017d642..8119813d8c24 100644
--- a/drivers/gpu/drm/nouveau/nvif/chan.c
+++ b/drivers/gpu/drm/nouveau/nvif/chan.c
@@ -83,8 +83,14 @@ nvif_chan_gpfifo_wait(struct nvif_chan *chan, u32 gpfifo_nr, u32 push_nr)
 			chan->gpfifo.free += chan->gpfifo.max + 1;
 
 		if (chan->gpfifo.free < gpfifo_nr) {
-			if (!time--)
+			if (!time--) {
+				/*
+				 * Clamped again, as by the GPFIFO push: the
+				 * pushbuffer wait above may have moved the end.
+				 */
+				push->end = push->cur;
 				return -ETIMEDOUT;
+			}
 			udelay(1);
 		}
 	}
-- 
2.55.0


