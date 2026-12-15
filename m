Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ACED4606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 14:50:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LJyFi+q9
Received: by kanga.kvack.org (Postfix)
	id 928EC6B00EF; Tue, 15 Dec 2026 09:50:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8D9356B05B1; Tue, 15 Dec 2026 09:50:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7C7D86B05B2; Tue, 15 Dec 2026 09:50:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 1580F6B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:50:56 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A937AC0734
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:50:55 +0000 (UTC)
X-FDA: 85546504470.27.AEC276C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id AD598A0014
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:50:53 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LJyFi+q9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797346253;
	b=SflCX9Kn/+ch3skFCASUeCHDSqC3eOqeOdyY381oVhjuVLmCqjVxylvL2l4koiD6rrOMrX
	KS4DieKOvMVDDt0oZUmup8H8vnIFNg7PKaKGZb6SkqbM/e/BxslC4zgUHOnpkRN42dpBZS
	jlv8fbfjttESiZi/DJHkMKhnkya90I0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797346253;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=4QKY80qeExuJcvho5IBHtjliRgOHTfnjLdII5XcM7d8=;
	b=WqWR+b9BEjaDG21IsKZYEGOD9UhGAvAvzCgAkJmc0+1etzGmthnfn1R2e/tX6VRVMmehFM
	xii09adq+sbG8tvuzbocjwXKAPsrjfDwz+jk3e2CgsxqyXvE3fSjXy4CcI5vR8O1NlCzgD
	Fl4hMOIx3VOPuEGo0E2No4bE1vnJRJE=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LJyFi+q9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9141A43B46;
	Tue, 15 Dec 2026 14:50:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C0C91F01568;
	Tue, 15 Dec 2026 14:50:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797346252;
	bh=4QKY80qeExuJcvho5IBHtjliRgOHTfnjLdII5XcM7d8=;
	h=Date:From:To:Cc:Subject;
	b=LJyFi+q9c48XjH/IIO4Yn+UaUk2ZX8SNHp5zpCrRDfr7WTCxq1nuh3bbEemtIbARP
	 OOjmSKwkR++OqsNjIYIt3Q9Y/lF4aPisXftczTGAy649egBZGdKCknjNNglNSOMXmL
	 mIB5rtjVAqUlPerRfjvV+K6ucF70C3KB+VSRoaULTGsW2wOGX2zsSpFXqwM6QeqqPc
	 fR0xOpGOH0BZyKQjOC9NJb5b9ANBZeo5nA4CMnGrEe4A3to93un+YsKzjPJwVIMdum
	 yewWMB9FLkDHmSjHIJpghjFfcJuexXKV3oFSdYGC+DCh/T+Duev8paD9fFrBhcHDNk
	 TO6AYYx3m1aGA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id A448B780043;
	Tue, 15 Dec 2026 09:50:51 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Tue, 15 Dec 2026 09:50:51 -0500
X-ME-Sender: <xms:y1Mha2ykZVSeiWNqlMmK7YG6pZKFv1WOQk3Q5C7OPcUJrtpOmGtsFg>
    <xme:y1Mha9HdHlg42XMvKPxAUTyoVm5vJyWipvno7gQ15HxY2LsRKGaneEOzbANLGfS6k
    p-y_WFTlyjNk2CR92Df8KDuwp9UHBtWqRVyHKpyh90csyRcXnf5nA>
X-ME-Proxy-Cause: dmFkZTGPwmWA/2b+nkJsbll+FJZvNL+FOcYDHJBnVm/NeJEeoersBS904mFd79f5kLS0dE
    MRcS0kMhUYu8D9FuC7BinwJjJrKJFwjoYCPjvwqSRiiD5I9YH7NMzYzudUePtTkZRF/tdE
    TO8BJIfNjht/khWzHzc1Bt54JADMf/4Yt3kYkXrKJczYhVSvnsoKTNnDm9ZHnbn+Rax4je
    a8OAiSokbj28tGRGimiFLXN7wd3wxkoIr79/qz9eA02wIYRfttAJBy+ECd/2HomiC8he6Z
    UrhJaRBS42frclio15QXRFB0836+4QUmp4w+nHBIsVu2MFOaeeP++XCkIM4KN/rv7KRCkH
    QdhovnM4O/XzSXIaWyAsP1Irzawol6rpJ4DJxs4UChi79dvlb7QIkr4AA3Y/tw3wYzBlRv
    qH9ejAZyus1auWTSSHUOac1aRZ8e9O1VOzkdz1B74naCYPnRCLfWCBb0reVJ3XBWcjfTJi
    lyZIXCVP6PqdgJeYSlhdjuNrlUdOkps7qBtZD0uogrkb/o5q8Bost8D2U87mAybvG0xgc2
    sSF3tfipK7CiaFB62179WQswio8zZP/s1YQdwWaXdyONzk/qmCMhzyN7HlxiyF2wiJVXQx
    doGYMgFTD0fY+XY43poqqyZUYHTOweHj9P08tdVli7lUnL8qXzTumM5UPopg
X-ME-Proxy: <xmx:y1Mhazkom6XFp4J9PT9o2lM2276qE2C9TF_ZkwTOhsp3O7fTAM0bRw>
    <xmx:y1MhaziiaXm0d8y90TADtwj8W8zrYBWxmMVvWKiUEjxiIpIA1HlOug>
    <xmx:y1Mha9hERi9lUoG0jAuWpeeJC_J2bsiEGPmnqdHImf9V6y5boHsGQg>
    <xmx:y1Mha1tTq6cEv6PQg885MokYcHpR_oGPWXF9bqdr4VMQS5MOyuTKOQ>
    <xmx:y1Mha1uNMdrmXlYcFfBlBjhDb_Z9sqnx0CSBi-NNCTOLtUrVJJOgGL6->
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 60F73F6008E; Tue, 15 Dec 2026 09:50:51 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: A59Lru3cptsw
Date: Tue, 15 Dec 2026 09:50:31 -0500
From: "Chris Mason" <mason@kernel.org>
To: "David Hildenbrand" <david@kernel.org>,
 "Andrew Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: "Kairui Song" <kasong@tencent.com>, "Zi Yan" <ziy@nvidia.com>,
 "Yeoreum Yun" <yeoreum.yun@arm.com>,
 "Matthew Brost" <matthew.brost@intel.com>,
 "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Byungchul Park" <byungchul@sk.com>,
 "Gregory Price" <gourry@gourry.net>,
 "Ying Huang" <ying.huang@linux.alibaba.com>,
 "Alistair Popple" <apopple@nvidia.com>, linux-kernel@vger.kernel.org
Message-Id: <20261215141331.35341-1-mason@kernel.org>
Subject: [PATCH] mm/migrate: unqueue a freed THP before dropping it
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: AD598A0014
X-Stat-Signature: 1u3bt7wd1fx4w6x1nqyhbenyy3kim6dw
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797346253-36429
X-HE-Meta: U2FsdGVkX1+6q0zwcP08zX3ECLRGonUo+4q84Fg079gj7wzw3vmDcesNYfEM3k6IBz7fMVhGGaFaAhwSqa80wVzhhJbno6MYgjv0GaYchMzgk5PvAjCUYpsBtDDcHkqj5oZaMhG+VovH0PzmAzmyhzG8fds8PQDHRV1SuvjdW1WSt4ROIS7as6Tz3rRrM5M1mNMNH8zMvd9te7OmdbpDr+ZbKU0NOhn9fLUTkyDrtAFjbjClti/1zfR+kVXMCYZrZ3zOjwchSHylxaFsdJQYMBYXmNZf83GM+J/9NTA/dCdm7oj5j4rPM7+QL+OpwQEiChpsI/pWiCLRYnrSpN59S8S6GJeFKn8RzVF3M1ubUfl9xB4FFUyyx0HzRVgSRJA8UyNWQ8tXZIN8258G9w4mWtfG1eognygspXowrj5pS6iF1Spd03MfDC4sf9DQtS1orKG2vx8hYJK6fXAqq1bBK5a4mPd465LGF5iH2U5XyBdP5Vk354QPZp/kNKRzSxKXBYUQdDVmQZaeK3PRh4UhzNBspm3IlKDiCp+kCkofldD1LdfBazWZJwUGb5YDyUlBU7Kn9dlQaqJr5UfB/z+UBf8RQTprSCP3KNP+LG05A36AyAP1MFmQbJxM5bwoWqz2e9Lb9Q8VBJAmzq+cJ1PLFpevo0/R6+XehFPET7qToET0ZG1pYfNheyFNGcK0GkCjIYSsyAerPmdqyz8gch0ku9VD7h4M1N+nYBdb8q4rcKX/ObmQGIFRqVNcZIA6aUI1iwcz4yEMj6Nzte0AW75vSWh1PfFyNc09oe60tT0keM1MZDjqf/JCda2ETcmgDpuuXEOMTp5gjJKjwzuj8CSdq+2Klep6qMR52whw+ApDWA1ykI1wDRk3+ePkQkRO+nIciHUCHsqFDvGBOMALolFCshK82PhHoEdct3TqnLe0ZqyJsW3tzsxTM8JsSdg4dug3c80GGg5Ht5tTTVHoQsu
 pQflvT+u
 RF3Pp0yeTbqY6jTo2T1FGuoqe8T/p8Q+VDrp0fojYi/xi27uLBg6UK/r6CgZ6Kq0Jd/la2a690P3rB+vs2dXBnBKhXBMMkRxBIh8aAqR03c8ONdkglVIa3MwPpxASIDdEtzMUsZpsp6jDYtfLjZSqU6Pc+rWo6sZF7Ew1ylSJLPivVIwECTVrjVwchs0TxGzI8eAcLnquJUoNrtCWZ6MofQ6XF0QS2huf5kxvlXZSef5iDVEZpexKVt0jnyueC7c1ebToaiZr1R3tlGOqUBNIfGhGUCK1K4+rGQQR7VIZZx3sQA1KTw+Q6c5W5TSFOGNueI/MQgbN2D5TyXwaZ54aHugHDV6Al8sqzJSOW+P1nmcHO/oyAZhOkiohpZSECwmCwa6jUd7XwQ+LomNzUanlF0d7t4JpwN0sawHKhnJeyobTjFWpIXEiX0zjolS6m75y5Yw/BihroxDDnylRZgKlrvR1FmqDVV4j2uri+tqllLrgObteR5o8J4Vq1KDu6LITspvYs4BiO5rAoRVH91xEE0hfqzC01mbaEzeZtdvabrJ3hgneW3GTmUC1bw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The deferred split shrinker oopses if it races with the migration of an
unmapped anonymous THP.

A THP stays on the deferred split queue when it's isolated, unless
migration manages to split it. If the process races in with an unmap,
migration sees a refcount of 1, and drops the THP without putting it
back on the LRU. A shrinker that grabs the THP in between is left
with the last reference, and splits the THP as if it were on the LRU:

  migrate_pages_batch()         deferred_split_scan()
    folio_ref_count() == 1
                                  folio_try_get()
    list_del(&folio->lru)
    migrate_folio_done()
      folio_put() // 2 -> 1
                                  split_folio()
                                    folio_ref_freeze() // succeeds
                                    lru_add_split_folio()
                                      // oops on poisoned folio->lru

This race was harmless until commit fea0f0ed65e8 ("mm/huge_memory: move
anon_vma handling into the anon split helper") allowed splitting an
unmapped anonymous THP.

The fix used here is to test a large folio's refcount by freezing it,
and to take the folio off the deferred split queue while it is frozen.

Fixes: fea0f0ed65e8 ("mm/huge_memory: move anon_vma handling into the anon split helper")
Signed-off-by: Chris Mason <mason@kernel.org>
---
This is an AI generated fix for a regression in v7.4-rc1.

I do have a repro for this one, happy to send if needed.

 mm/migrate.c | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/mm/migrate.c b/mm/migrate.c
index 7841968dd1f52..7a6d2115b1c53 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -1829,6 +1829,26 @@ static void migrate_folios_undo_unused(struct list_head *pending_folios,
 	list_splice(pending_folios, from);
 }
 
+/*
+ * Returns true if we hold the last reference to an isolated folio, and may
+ * drop it without putting the folio back on the LRU.
+ *
+ * A large folio has to leave the deferred split queue for that. Otherwise
+ * deferred_split_scan() could still take a reference, and split the folio as
+ * if it were on the LRU.
+ */
+static bool folio_unqueue_if_last_ref(struct folio *folio)
+{
+	if (!folio_test_large(folio))
+		return folio_ref_count(folio) == 1;
+
+	if (!folio_ref_freeze(folio, 1))
+		return false;
+	folio_unqueue_deferred_split(folio);
+	folio_ref_unfreeze(folio, 1);
+	return true;
+}
+
 /*
  * migrate_pages_batch() first unmaps folios in the from list as many as
  * possible, then move the unmapped folios.
@@ -1943,7 +1963,7 @@ static int migrate_pages_batch(struct list_head *from,
 			 * was freed from under us, so just drop our reference.
 			 */
 			if (likely(!page_has_movable_ops(&folio->page)) &&
-			    folio_ref_count(folio) == 1) {
+			    folio_unqueue_if_last_ref(folio)) {
 				folio_clear_active(folio);
 				folio_clear_unevictable(folio);
 				list_del(&folio->lru);

base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a

