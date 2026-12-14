Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 693EA606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 22:29:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JYHejMfK
Received: by kanga.kvack.org (Postfix)
	id 67DBE6B05B1; Mon, 14 Dec 2026 17:29:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 62DC16B05B2; Mon, 14 Dec 2026 17:29:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5435A6B05B4; Mon, 14 Dec 2026 17:29:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 232FD6B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:29:00 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 84E8F1A053D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:28:59 +0000 (UTC)
X-FDA: 85544029998.15.97D1B0C
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by imf03.hostedemail.com (Postfix) with ESMTP id C3AD42000E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:28:57 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=JYHejMfK;
	spf=pass (imf03.hostedemail.com: domain of 3qG0gawgKCGUVNKDZDMDJRRJOH.FRPOLQXa-PPNYDFN.RUJ@flex--skhawaja.bounces.google.com designates 209.85.210.71 as permitted sender) smtp.mailfrom=3qG0gawgKCGUVNKDZDMDJRRJOH.FRPOLQXa-PPNYDFN.RUJ@flex--skhawaja.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797287337;
	b=WeSxodUD3y8Ja5PtKay8irb3QzgaTcoitmoXJhKqUFSGkAbHSv7mTm1kT9GqnE7qUk+ut2
	1ZtaVLbcSGL3bwrzrjGTRrPRlYJVIGIxq0Z9rxwQaUlJL0AtXEz+9eFy9ZxWqtBd++xdkr
	RVMGy+I4Lyj+mfMLwqNKW/tjYofEEPc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797287337;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=oAcEQuwDl8fPmtKbEBfxLSLMhozmuOUPV1YGCG1NpHA=;
	b=VKmp5lyMj0N0DfGGN30Rbe7MtEI7/splPg+swOzP7bn1xQ9lr9g0y3aVMsVAEY37OorbjT
	zTNiC9uLO3JlxktEgJKcjyfCcGsxGZwrco59MLW/8Yi5QFrooDgYsua1M7yVOQ+LvA+q2h
	m+AsH/5uBZ7tvhySMS1MPTIqUNFsNIc=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=JYHejMfK;
	spf=pass (imf03.hostedemail.com: domain of 3qG0gawgKCGUVNKDZDMDJRRJOH.FRPOLQXa-PPNYDFN.RUJ@flex--skhawaja.bounces.google.com designates 209.85.210.71 as permitted sender) smtp.mailfrom=3qG0gawgKCGUVNKDZDMDJRRJOH.FRPOLQXa-PPNYDFN.RUJ@flex--skhawaja.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-862b952fb06so16437a34.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:28:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797287337; x=1797892137; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oAcEQuwDl8fPmtKbEBfxLSLMhozmuOUPV1YGCG1NpHA=;
        b=JYHejMfKgmIVPv4HGNVG6HbmZsKwi+HVut9fQcaUb993FmRMjIdWPbXEnI187AhuOX
         eTNjyBk9GtAzWqdR1v0BEcsnBetsV8wQoJoIrhyBm21rM3O2YJdAxMOK8DHJTejMfSU2
         3grRInwIhbYGwJEAtZvy4QMCwnoiDZtIt4Sy+HawGYa+vwwwPgiGgIoRMzubdypKYyHt
         ebaG73tCmuRcQJkr36vAb6AcPqYM51XVWCzAaOnLNKJnKrcNEfSjtPzYgEf6JBdFN7Gd
         tO898fCiT6vMv2Qfh/4gR3yfEElP495U3pJ0o0KGxbvRmcUjyBD8qifymzSuuMpJ9u2o
         jzuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287337; x=1797892137;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oAcEQuwDl8fPmtKbEBfxLSLMhozmuOUPV1YGCG1NpHA=;
        b=RnD55tgk3sXAG4eHTEOCJJ5/1fwIG9CioNmJPanGo1EYm8ph62KrwfvDIbHA98K/YI
         uag+ADZ7HL1m3rzX4OtQjZAVl4y9hhLZa5zdkufvu0mApAf2ISKBLIasdOHJ+FdY7QQD
         DDxzUxmzTRDSI4UFZMTSkB+23eJl/77wIY3DYeIPjN5OLzADr9IV+4ig1rqMVrYF3Vsl
         88I1GHgZrv6xe9NMNbpNvlYadkT5Qkds+gGofSIeFTLFVuHwE7cp4EzmKQFvXHtTUJDw
         wMg3SSBgXhsKeTgHQzWumS89EukLT8TtXMMEIjmsDm5JFd5+alk8jViaDuUpJjk7ErZF
         4cPQ==
X-Forwarded-Encrypted: i=1; AL+hErGJKD/gi5165tETCmOmqBgnQWPOVowEr4WDtqUZOKXRQAO1oxhNcAKUlOzi996HCtRo2jNkqcYO9g==@kvack.org
X-Gm-Message-State: APuU4Z/Ro04tiASBToBnH28xpO0g5pyOIxbg6qiiRr37s64Y4k880k3n
	aJsXaZP8fD8WkF15IzOkeLr8uTwVJ919v1DcWbxwV8801xOSgcpohmw4hsUK+ZLk/zK43/xTTwE
	brQo2QYJSQ4UzzA==
X-Received: from iocny17-n2.prod.google.com ([2002:a05:6602:c751:20b0:9ea:2162:c663])
 (user=skhawaja job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1993:b0:6de:aeea:5c90 with SMTP id 006d021491bc7-71c62364bf7mr6629113eaf.26.1797287336653;
 Mon, 14 Dec 2026 14:28:56 -0800 (PST)
Date: Mon, 14 Dec 2026 22:28:54 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261214222854.2845225-1-skhawaja@google.com>
Subject: [PATCH] mm/gup: recheck i_size under the folio lock in memfd_pin_folios()
From: Samiullah Khawaja <skhawaja@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Gerd Hoffmann <kraxel@redhat.com>, 
	Dave Airlie <airlied@redhat.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Samiullah Khawaja <skhawaja@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: 4oeskrji6ui9ej6pbgjgio9xzmes96h4
X-Rspam-User:
X-Rspamd-Queue-Id: C3AD42000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797287337-578739
X-HE-Meta: U2FsdGVkX193x0VvplPdBpz/FTqnt5xWM4RkSMj6DTIynNnNm6zHmzxP7V6JGs3x8kHg/U5O55I47XfnhxF9zcvtcJygFjtpnwlxMOj36KESJPip8RaCW8EnPvfoDUJSy9LgqiuSZAN2vNtDdAsI+JFELCHeEEQqkxk2yxQ8VWmicBEGLK1dyFIOOj74gVve05Ge8AcMaH2HF4JQZBotVNzpD+jqOLSkRJpVBv7Ytw5tx8t++qRoISfy4ra0MCcJxfuJrx2a22R0ubtCIpKlfoJMpgNcXbqFaINg72bbQ3Y1BnmQcuMyOzLiC9P8DIWgDvrkH4bxSFBSuGauh3B73A2fDx4IX1p5UD5373r4YMcd75smuZgcsYqy17K0RvlR0V7gguoaDCmQ89yaIjQwii0sgLNosqC5e2Au/nL7zD9/IDQR0Xu4LfWUULfgoHtCY67kIB0Z+JYyCbem3/o8dQon9kryh3a493nDwHSh8vAnHrJkS2A5hTF+Kim5BTeA3cg7xKF7Ag/nVNXIMkFO7aAKPhcSfPn934pqgNXFj57qoKwg0AxQnejmxh8hNxlG44Hj1ieQRNY80K+nwku1/XnDDvV7p+ArXubDz3/+e0i1yuysQTfNUZXHoHTXQq7xFnm+HOqesLaT1/k+DFgQD9AjQ/dETWgfgGOe+k9oCroLmeFWI/j9CioyXEOccPxDwzn2opWLsfU1ZxRR9NQjHFhFghDPt9J1daqlM7ZD4M4N1vYzLZiCKpnwJ7Bcfa2p/KPvXu74urrlHShYuds+VcyVv/PHgg0woTn6D/e1gPW653xRQroDrtd3Ymtp3/F5CORYEDy3aOq05kI6R2Fmxvznm+rWnViSaj4JWsR4MKYq8ux7n4/rnKB/3PbFU2uqnS6SPWPwaKFba9DO49XFCTxG8ov448hOMxhXPwszweYMLZpExaFwhlEtuhjhWnJvrU3ThfIPHS4h1oWzXfc
 MJCANNM+
 Tvh6j5xZwclZLvjDfp9WRJ3LM+j8NFDipj7pfG9BM6N5xVPHJZpe7JsIVOfBPn6G00pgfKTNZ1GWttYpiIWjUp6wkpCMwbL3oYjZ27HVti/LnD1LzFtGnn1AgJH7UcAejBkxWC/jeeNxgRrwWo4eips+e3Yd3SDwBSDdKQ1vssdJJ93I8wbRiBYk6m1P20nufKrlsYuGaBhuwNadlmOOr/ESOyRTpSBTnlXeYhxfwtIRMAQdqFBvAHYfHvkYyD6gTZMDmve8q5fXaDJOeuFjJzUXQwJurTlg8+yd2SEF+gQMBPYmrUN2B65vPlv1noO4ChF+tfsE96NfQxvW5IStYlAQCx8I6CeWccwrW0W7BBnioeudDyBCAscXIYIDhEoyUlf1uExSwCsO2NDhKavO1Xgg9cENkgYSHTaLkzzmKCeJhYlOxq6YvAz8YArNM7ixahUKVg/wDH7jKB6A6TUpV+nS7/s0EJwTPZjeFIA2N7XMIiBe325SIAj0wjFNVx7S5bvzy0UEkyT2cnSfyevErcJeQkAUAMFwrsx/aBxW2XQ8RSGe/kGyUiHndFHFou1OUrNNRNjQxj3wqDqChsYrukS/XzpJXM+v7LtzAwoiaIkQpLo4ZxQL5/p69T1UZzh1d1OMTUp51OKLucMrcwxe87avlB2nj+a/uJ6zfmwWIPpDO4JYty7ziUJ+v8xdkpgskE1aRJYih97J7uKPOKVU4CXdVQ6iKnuuvsngcRlfS5SgK+EpXPmAdhubBRZnf2vkl+/Xp+LxNfoUZ/3COJa9yWmrlUvi5YsPcuIlgx7nNPPpkjk2WEbCrWxn6824XnMJbP2nL5/tI1Io3Qjk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

memfd_pin_folios() checks the requested range against i_size once at
entry and then walks the page cache without looking at i_size again. If
the memfd is truncated and the same range is filled again with
fallocate(FALLOC_FL_KEEP_SIZE) while the pin is in progress, the lookup
finds folios past EOF and pins them.

Check the folio position against i_size under the folio lock, next to
the folio->mapping recheck, and fail the pin if the folio is past EOF.

Tested with a reproducer that truncates the tail of a memfd and fills it
again with fallocate(FALLOC_FL_KEEP_SIZE) while IOMMU_IOAS_MAP_FILE maps
it into an iommufd mock domain. Without this patch 121 of 2000 maps
pinned folios past EOF, with it none did. The iommufd selftests show no
change.

Fixes: 89c1905d9c14 ("mm/gup: introduce memfd_pin_folios() for pinning memfd folios")
Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
---
 mm/gup.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/mm/gup.c b/mm/gup.c
index ace9e6832a39..4561089261a0 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -3702,6 +3702,18 @@ long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 					break;
 				}
 
+				/*
+				 * The memfd might have been truncated after the
+				 * i_size check above.
+				 */
+				if (unlikely(folio_pos(folio) >=
+					     i_size_read(file_inode(memfd)))) {
+					folio_unlock(folio);
+					folio_batch_release(&fbatch);
+					ret = -EINVAL;
+					goto err;
+				}
+
 				ret = try_grab_folio(folio, 1, FOLL_PIN);
 				if (ret) {
 					folio_unlock(folio);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


