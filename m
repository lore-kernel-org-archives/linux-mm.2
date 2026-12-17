Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8EDDE606A326
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 04:43:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BaWgQwCI
Received: by kanga.kvack.org (Postfix)
	id 933346B05BE; Wed, 16 Dec 2026 23:43:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 909D36B05BF; Wed, 16 Dec 2026 23:43:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7F8D86B05C0; Wed, 16 Dec 2026 23:43:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 598DC6B05BE
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 23:43:13 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id CEF751A01D9
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:43:12 +0000 (UTC)
X-FDA: 85552230624.23.326D698
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf08.hostedemail.com (Postfix) with ESMTP id A32CE16000B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:43:10 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=BaWgQwCI;
	spf=pass (imf08.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797482590;
	b=yT1qlBRpbi5NRG1AEuBZsjMVvM7z9rp4YPzAdEq3JtbwpMaba1BbfsAucMf3/TwlXzyPkn
	dG5/5FLe/pyVmjmR2jc35z4wSj4+NcQ5+AId4xDpVSBcBW46YvI2Y05VturpjiKfFWMg5o
	fE4Hub75ErAQiPAXsq++dxDtC7YF75c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797482590;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=b6uBFBemsr8NwIgNefHF9YTNTwqMWfb4/QIoNaXgdAc=;
	b=Lylc0DlIIObjNvWw3CKzp8nS1yBfSX2UHgq6zrugjMBo6A48vMg5+MaCeOoOTSGLHjMofC
	QtC9LWT3ttUkSuc5o+JpmNK0UDrkveE0sKuxamTwsEo5ZDyKYF4Wv9SEeFOfcaNLk9QJ29
	WzyF3yn12+dCVXypXY8LpUQGYGOHCGc=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=BaWgQwCI;
	spf=pass (imf08.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797482590;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=b6uBFBemsr8NwIgNefHF9YTNTwqMWfb4/QIoNaXgdAc=;
	b=BaWgQwCISM2qp4STtbdyw3wmhy1+QWoI2P+YFkv5u7Y/hG8SoaoZI2WNXxA6I8Mmec58M9
	3c8wyivC8qukO9mYRt8bxBUXr0pT76H90CzUYZIOjn4cCBRV3cuVIF1kfvXEjO87PltWyI
	LvxqhaJMMuIYntg88nkM2Z0vUT+FH/c=
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-526-pFhy5h8KNyiCTnQNpSSrfw-1; Thu, 17 Dec 2026 04:43:08 +0000
X-MC-Unique: pFhy5h8KNyiCTnQNpSSrfw-1
X-Mimecast-MFC-AGG-ID: pFhy5h8KNyiCTnQNpSSrfw_1797482587
Received: by mail-lf1-f70.google.com with SMTP id 2adb3069b0e04-5c3b255340dso88979e87.2
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:43:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482587; x=1798087387;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b6uBFBemsr8NwIgNefHF9YTNTwqMWfb4/QIoNaXgdAc=;
        b=yDt0tPDIULKdpBJlrPUf/Gc2PM0IhXRNIkQOBiqqqA22FRuVy0IexHIdAnm/ZfJy4T
         rVtLCVqkjS+gNHy2pK8PyqRNXNOSIR8RJ/HdlbyVTOQe9lqP7Xq+BC6/ytdV5pWo7kQY
         4a/KuE9eXu+WsNLI6kR5Xwr6Ccqx1K5AcXFN5UJOK5ey4+y769VdPZwsuGsPc/KaSCzn
         Ijn779pCeA5CHbWshhinALmBLUKKeLZ662nFNc1fPzmvnChmjRNKhOkXEEJEBumjcVkr
         2+PUQanW4Dq/4wuE5VCKlvT0Oc11FpoXYRmPFUZnIpVQB2LQ5qV0As1hzsnV7QERHgqK
         SYQQ==
X-Gm-Message-State: AB4q+uECudKCmb6zC2R7uVCVy6ambouS9DjX0yFvV8HTp7TwXbhmqdAE
	w7b3+jujqZVOov8moFy4qmwbJmT82HPqMZtwM0iEqNgWZsRE7bf+RB4PSzfOgIIx793sS9FBfmh
	XRI4Ui3NZ1qqYU31z0Mbo4fpNCKF6NBsoP7m9tlo9yIEAB+h7twVkb3xTUH97Y0onypA9b570xf
	nkVT6pnQQ4N0UAbayELYovi5yrsDVxl9IP0AkBgw==
X-Gm-Gg: AZFdTZfeSYJOTLmv/NHPm6+vuAUSz9y1bCHCW4KzzrMvF/ZKOrfz9VrWTDxzfw/DEUO
	yq74FFdvC6zMa8PObdvn1FVHvGLfjSNrWhVJBI4zkKwn9Hp1vCrTLB94klybR6uLTtajUU6RFgb
	d1pEyYzEPdQdji9vkNCbr7nVr27AB8fyIC0TEj55YLrmyPgWTzRoye2NPGroYZ2i8UmDtZv4cCh
	ouCLTEtks9TnNVC9rBtXmvFetl7f/k0mMXFvz0WFvy7xtFnGRFgUD7ggVbXCW8+5iLcaeEKvD1W
	o+7ruKAaCVDwnmAKN5G3UJQ/8GMaZUP3L/xJEfbl+MdHmGaTJCptnWmiUE/2+1sMTk+IIYN7Aj7
	S7Qq31xweipuITkOOhlapVhuraWJP+S76l0Ns0NwquMiw2mWSBUp73wKhHw2wjHjhDc4iZ6Njsw
	XMGHQ5
X-Received: by 2002:a05:6512:2308:b0:5be:536e:cfbc with SMTP id 2adb3069b0e04-5c55aee98c6mr166059e87.17.1797482587112;
        Wed, 16 Dec 2026 20:43:07 -0800 (PST)
X-Received: by 2002:a05:6512:2308:b0:5be:536e:cfbc with SMTP id 2adb3069b0e04-5c55aee98c6mr166031e87.17.1797482586543;
        Wed, 16 Dec 2026 20:43:06 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.43.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:43:05 -0800 (PST)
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
Subject: [PATCH v19 10/19] lib/test_hmm: don't invalidate the page past the end of the range
Date: Thu, 17 Dec 2026 06:41:59 +0200
Message-ID: <20261217044208.3464597-11-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: O4OfPEpAzHXt-MMMb7YhkJ_Ij-LbgcxHhoxV5F8ZW4s_1797482587
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: owk1znao1my3qn7qed5enztudthxafz1
X-Rspam-User:
X-Rspamd-Queue-Id: A32CE16000B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797482590-169512
X-HE-Meta: U2FsdGVkX1/nSD5F0skUfWDMpo4Q39R+1/afnIX5NYZwfE//GGCKuimP3nQ83sArxXOLWTJS3cE53J8fBja/Xfl/UPOlr3lTYqnFFNe8U2bWbWcX91aKo9zL3zJzHQE6hm9pjX3fbG5Jfyx/DR+SJP84LGwTp6WJj3jq/6gmnprUrk7gxgLKbuJ7McG2YwDm38LY1f1pVAtoiS30GfHAOi4bxc2ez/DGfDjMWdHvlmaTVYVI1MPKq601Xm6GFJ5V9X+AzDqdkQX207Pd3d5rQDdfN3mlIriz64dez57sBVG0mUvf1BY74HjxtyKsxihFP4DMbPaFAVbalm/yIQ6+woiONXm70iisW7xM3d+/3vXu2fv5Fs4rvD8h4xRYJA5aazctZjBCLZqYBVxhpaJ8thIG8TlJDrPBYc58ovGbj99G7DWaNamRwE12n8XynkUGYbRUJpF1LglTj8x0YEvx+eXw+ko2YwTMoTDHtAFixX6ye0ZHPajb4qt5GtlL6hiG8l57Aw13DrISmno5VdP0MlepQR/ooGADrYlssRJsHVBLL7JUgLtzioWNQs/sfZiaFQXsZPJ5C+lI7q5BDByHh0OUtKhpJ/1CDhnrnjhJRlkldZQ0U72Q5DnX78p97C4AG2mvUKjcftU+1cfaOYaL2TJo13XXbsaJbLsmGta9NrA7Z5RnkQ/XXzdLY3FqJwV4t8ispEoIyWRsW+EceyGv5kxFwRVpEdR6tC+lsXWDyXjbqhJ3oRzQI6pZrfafV8MOVdUNVGW0Ww999jeFLDrZ5TYdsyja/2qpw6XWDKLshypezrf7eG4CTRFoRPcYnh0+kUcabX0W9IPmhuyKsw+dBgSQubgY/oOrhBvx86BPwibS/jsWtXStrcDjRNTDMkjqgEqOvyhm0sr2JElcsWABZH+OCeeLRhjpN/wXUBm+xwyX+tKbvVr1i9meJs5u2l4r2vmkSApw/QC+Znz7VjI
 7nIJQmn5
 zphmsJACbtIZRz0L2K7pQUR1KDIm6eAXwkJxpwoX/X+LY30bAnafcyoUN9vT9y3jWp9j9S62bgjbBRQ7/0hLzx45X+KZdDeZ9+iaCuhauu14lnH/74PN2htog8D1oNo2AKaS8+0zGE/KSLQhkr9jcesZ7iXUrCJaOYUlFzvnIRp0IRHgiFQUJR0aEElGXzpK/tJ+ATwroW7fd7gFKv5YsbWQdRBr/IJzIZjl65Wi5QH0tyNiM5k9STa2tqttLCI0F9+M4IcD/xAfLxeaSCBjpgjHyQtLwPeOwjiQbzXOtvrAGthCpRy/r5mAHrJfsI0eD1cp+uruVFMN0KhmzTsl9luQvrSNtGIadDA8ff0alPayz6aVMchpvEeUX9lBqkx0z5oyvnb1rcdbO4+gBZoS5hUzcTb0Ybr+D/RGSH3GVvbVC6g046n95X0hiUc5LAoc3h8aianmU4SAI1gWqLy2acsADlf3jQFPPtT1fPY1O/zoXvQQiLKKnmJqOhGN9FkyLDv0imfcJhVHAat+DmJefYtnYIXUJt4k4GobHaQ58l9P6onLD5G3TjwicFuHrpW+MU49lJQdASZCR8wquvf+OBInbATEro+PMJe77G/f0GduNgspCzDn8hvahpQ7neAuJvQWrCdf+6euw819r/kOvjw2G9A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mika Penttilä <mpenttil@redhat.com>

The last index of xa_for_each_range() is inclusive, so
dmirror_do_update() erases the entry of the page at range->end too,
which is outside the invalidated range. The device then faults that
page again; for a device private page that is still mapped only by the
device, nothing maps it again and a later read of it fails with
-ENOENT.

Stop at the last page of the range.

Fixes: b2ef9f5a5cb3 ("mm/hmm/test: add selftest driver for HMM")
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 lib/test_hmm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/test_hmm.c b/lib/test_hmm.c
index 63226caea5da..545e4d39e621 100644
--- a/lib/test_hmm.c
+++ b/lib/test_hmm.c
@@ -315,7 +315,7 @@ static void dmirror_do_update(struct dmirror *dmirror, unsigned long start,
 	 * Therefore, it is OK to just clear the entry.
 	 */
 	xa_for_each_range(&dmirror->pt, pfn, entry, start >> PAGE_SHIFT,
-			  end >> PAGE_SHIFT)
+			  (end >> PAGE_SHIFT) - 1)
 		xa_erase(&dmirror->pt, pfn);
 }
 
-- 
2.55.0


