Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 52B9A606A32E
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:14:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ms8t3sy8
Received: by kanga.kvack.org (Postfix)
	id 7F8B66B05C2; Mon, 14 Dec 2026 05:14:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7A9546B05C1; Mon, 14 Dec 2026 05:14:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 670706B05C4; Mon, 14 Dec 2026 05:14:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 461D76B05C2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:14:48 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7BD841C43C1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:14:46 +0000 (UTC)
X-FDA: 85542179772.16.6D51277
Received: from out203-205-221-149.mail.qq.com (out203-205-221-149.mail.qq.com [203.205.221.149])
	by imf17.hostedemail.com (Postfix) with ESMTP id C203D40013
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:14:43 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=qq.com header.s=s201512 header.b=ms8t3sy8;
	spf=pass (imf17.hostedemail.com: domain of 1045704958@qq.com designates 203.205.221.149 as permitted sender) smtp.mailfrom=1045704958@qq.com;
	dmarc=pass (policy=quarantine) header.from=qq.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797243285;
	b=O7a0u80ZQLVSSe5ACn9ykyVpxWv/+FYFq/jpDyNBmactRJWL6zDERLdx3Q182KeqkYwt5a
	VGI6TksCLJykrtbLA68NLl3oj44AxqSrcDgLRTu3Hzg+wqioM+uLJ2Io7ZSyrcwi7K21JX
	JAO4HC4eTVIqW/d3f/opGCexHhJsLa8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797243285;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=yNGIkaFZrWwM4LUv90k05hSflE9eZNT1d2Mt2e+MN0M=;
	b=43tQeTGprWW1+f6UI3XniUUYLH3X6Sqn/42hdIoGZJq9buA8WlOT5foxrs1C2Fqxt/vbaU
	+8aN490X6rJShmQty3Lv7n9SeVLU+3yZIcmgbrMGt2YDN25TJ0Z4mMZ1u0lqmGBi7U2Aoz
	+JaiNgcj9YaVo+eSo8rHwSQgVD+vySo=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=qq.com header.s=s201512 header.b=ms8t3sy8;
	spf=pass (imf17.hostedemail.com: domain of 1045704958@qq.com designates 203.205.221.149 as permitted sender) smtp.mailfrom=1045704958@qq.com;
	dmarc=pass (policy=quarantine) header.from=qq.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797243277; bh=yNGIkaFZrWwM4LUv90k05hSflE9eZNT1d2Mt2e+MN0M=;
	h=From:To:Cc:Subject:Date;
	b=ms8t3sy8tRpsQCl1+EfDxPrq1rTc+dsYBgwroTlKNJyGdsEpew09QzOO22p+tAvOM
	 t/1FbMcABwpLTpMio06xVX/qmWrBbqGKj+D8+EVYzlH2DP4g5yXGSFAP/63eFPBsJx
	 jaIer/HDhYvXWwra4Zad92vSx81NMo8Mhw/ET6Ik=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 39D06AD4; Mon, 14 Dec 2026 18:14:29 +0800
X-QQ-mid: xmsmtpt1797243269tm2baizwl
Message-ID: <tencent_66672DB6A7D1EE57BA0D15B642CFF0456808@qq.com>
X-QQ-XMAILINFO: OVFdYp27KdlJ36INDcNSd9uH2l+K/mLoMXM2zy9b8M1DGn+1vs9TbPRvv4rdgv
	 6b1rUa7vajuACFpzCRIn+/urVCJvQJg0GsskZIKhrosAt8V3hE8E0/Q4exlM+MjW8xrOuupT/AqN
	 k3nI9QT5d7n+t3GrMD06ZpbkXecV2d/SFoGTzxjih6cSdfPfbyOA7DHtl2VeWRPERzSGWehiyScQ
	 xNHdo/joyNMp3+QXVb+8pWIOb0D9Q6O9r6964Wv6Yzcwjyv+SIwv84VGJpdhrVBVKEuHxvfRjX94
	 9THC+A2M+ut5E5CZt874Bx76KlQM8WQdEx9KoFt7m9595zVn9GFQoYrgUi+/0YKTXs8SL4Zzzxdd
	 6LGUKfbzEy1TpGxh+KDbbT8QY7Q9iVjAUbk5GxwTF6B/l2IgQVUmGgrN1+3zVnHpCwLBw0cLHgjM
	 42OMRIcjO+em4x5mrvg+h9rlRM82nqCWiXNo9ufepyJMHsI2hr3+MY6A6StlHi8GwpyFFm6sWY+r
	 +hhDtJG+g7iUqmvmdneRdfh0XXtDmWQeAEvgmjpNje5DxdoUAqTwZEchwo7KsV3auk+zUpZVTG60
	 GR2IFo+1C0Nvier+sFw58a72wU/nC7jKmkCjknQasAnxsaiHrXmSEAXau/Es+rcynrmldbjT0xaz
	 JgJuWqdXI20BHhSaCEqODgZTPNg9wDZqD4hID4MsGz048rN90H1eLajuInplLpBAy5/bgbhEzd9U
	 to4vKWMJuAoKswSMNnWj6wS/1j6t3QT3gAVpB4PyNvLv/JrdFzAa8IB69O6XwG1sasqTXw3tSgLI
	 1GKYdmlf+HO6q9KIFwvtF7wHnF1kTaN39X4Vepr2RI256rSan1DJWcH0Jjf5ttdJUjfEKRWZY1FG
	 HaMouUjy4KJCh/JG+AKdEDP7U8xcsPzpYqgJkXZtfBtcOAy5IcXMTu4PEUG1oC4wVqKq2jjk+oHc
	 d+xA9GbhLMueQ+W0fa9+BlhNnAbvHnsyMUqy5EXm37LJ1H7iBpT2NHIDKSMiaEcg41CoIC4BwH/S
	 KKOciXKCJjFlR381EWvW2bpZYSWdAN7gRMVazRPxsHMe9aW6+4g7wijOHbrPY/WoG1s9fL7APvRV
	 ibRent
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Jingyi Sun <1045704958@qq.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Jan Kara <jack@suse.cz>,
	Matthew Wilcox <willy@infradead.org>
Cc: linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] mm/page-writeback: avoid 32-bit overflow in node_dirty_limit()
Date: Mon, 14 Dec 2026 18:14:26 +0800
X-OQ-MSGID: <20261214101426.109344-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ef4teqbaay9keudhwk95seyyo5hims6f
X-Rspam-User:
X-Rspamd-Queue-Id: C203D40013
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797243283-374567
X-HE-Meta: U2FsdGVkX19aHJuosKiChP3+FyvWTtEHeCklABuC9BeCQI91MPjkbcWqYMXDC7cQ2JNOkBpo27m8EzTTmpvhIR1L/6LuO5J2LS8pHtQl/FApsrG4w86Heiuq/KIcIENOLNcOwrp3zWd9FC5E+XV2zmmke92+65/WQBIjCn2z+yxyzfFGHXgSJwa4RyG7YQweBR9GMQTQCjfl56rqR1gd7A5etSfbwezlgFmiAmsYS6CiazZXlOv1mKvpKXRiojpq936c4/3gwrO9l7Rq3R4YbAGG181DOAcTCaqMEgJN/i62VjVCgd7mHDLbJTGtv9CmTX616PCe5GzkE/F1dh1ga2x1oPGCIJinrIOgWMIe3h5XaUh0k2dmoEmXRuxFnn05Nyz7cAuWgAEncnd4vw8Bs8cm+j3zYa0i48HlsOfDzAv1R+Vjfu7wRhY7eOUN/r/HEGh/9M8kF5fhbdEhhNxABcyyfUSBDY0wPERwS0mbghjbr9zZ5Ogkhcxx5kV+AEQ9VNUI4zcO23MpAR2IxWGaC8yLqA9S4twKMJjN8nua4VJEpXYveTziYIBlMxAY/K0Nc54zRRycmVNMbmQnBOz5Ix9lEdIJa3reJT26hncqqcx6yoI/ElOMGdIOS9ofW83SP1NFcioZIqr9nhtf6bgAPsvfMis0Chjs4ycHkk/YFtmslQrvVra6nxmBo5vWedBeE/7xeBvo0FhTdnoefJ3t9e+i31m3Un1AxcI1BaoR1u/9aWAWLsTAgEVTItARrx9d72Bw4tbo4gb/9H5N3msJGQfThTS1elgNGQc7LaAhIX5ReC/5O9TGdCBQlahIAlCUsyGhYZmjcgqZd5LtYO9bZtwuaOtVfvTERH4c56PpSugUzgBoHiGv8V7CbhLqZ9JLRfks2P233h0Ty++6RbVv2IPzUY4cTjW9cZ05ci+X+qWn9+nNbs7sU18cyu9PYk90e0819xaDBkRM8ExJ5Bl
 s3ttY0/s
 JJIIFQ6gKysVnxHpuHJ30f7CvKOU7w4ID7xKtEKvlh6MIgJuo7h4jxOvUCaU22Nr0oaFnIN5R04RnjbyLbXqUizGsVZXrZgHdvbuMvUwTi760NB3S70C+IWOKNgisTlU0F1nR6e5ldIPJTnXeRcgCHOh+WT//JfUatqI5/avHcyqsgr2iyGSIcjGIYUxERMWpx/CRK4n+l/7sYe5n3sA0UYBKa9JvhRfKtTgCqd1va0COLNmMpN/YM5fp1Gko4PMap4qsbgbuseaU4fKgowvG0LMI36ddtU8lhsg9PxExJby89w3DOP9Atn6shZ7FK+FCiXUBxE84wNMp3BVZmFf2+WabOv5lDXi80TuOuz6ALKzNzcngNbiuwv4cPiNVh2yu5tZ6smYL3zGGYSVfdkpnWIUX6B9Jea68etPjEa0DzAXtYJo/UYBe+XBl09fjQT8wJyQPLT2SZoJYhayc0kmRAefuN0olm1d4O1GVxWi9tkNSm4Q=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In node_dirty_limit(), when vm_dirty_bytes is set, the expression
DIV_ROUND_UP(vm_dirty_bytes, PAGE_SIZE) * node_memory /
global_dirtyable_memory() multiplies two page counts in unsigned long
arithmetic before dividing.

On 32-bit systems (including single-node UMA machines, since
node_dirty_ok() is called from get_page_from_freelist()), even modest
configurations overflow 32-bit unsigned long. For example, with
200,000 dirtyable pages (~800 MiB) and vm.dirty_bytes = 100 MiB
(25,600 pages), 25,600 * 200,000 wraps modulo 2^32 and yields 4,125
pages (~16 MiB) instead of 25,600 pages (and can collapse to 0 when
the product is near a multiple of 2^32).

Use mul_u64_u64_div_u64() to avoid intermediate multiplication
overflow on both 32-bit and 64-bit architectures.

Fixes: a756cf590853 ("mm: try to distribute dirty pages fairly across zones")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 mm/page-writeback.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/page-writeback.c b/mm/page-writeback.c
index 0694ec4098f6..e2ee17f18f81 100644
--- a/mm/page-writeback.c
+++ b/mm/page-writeback.c
@@ -441,8 +441,8 @@ static unsigned long node_dirty_limit(struct pglist_data *pgdat)
 	unsigned long dirty;
 
 	if (vm_dirty_bytes)
-		dirty = DIV_ROUND_UP(vm_dirty_bytes, PAGE_SIZE) *
-			node_memory / global_dirtyable_memory();
+		dirty = mul_u64_u64_div_u64(DIV_ROUND_UP(vm_dirty_bytes, PAGE_SIZE),
+					    node_memory, global_dirtyable_memory());
 	else
 		dirty = vm_dirty_ratio * node_memory / 100;
 
-- 
2.43.0


