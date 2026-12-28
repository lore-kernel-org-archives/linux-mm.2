Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4F09E606A335
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 17:01:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L26uVGhV
Received: by kanga.kvack.org (Postfix)
	id 64A676B00EF; Mon, 28 Dec 2026 12:01:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5D4F26B05B0; Mon, 28 Dec 2026 12:01:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 49C226B05B2; Mon, 28 Dec 2026 12:01:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DBFDA6B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 12:01:45 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 4D3F31A01AC
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 17:01:45 +0000 (UTC)
X-FDA: 85594008570.18.29EBF8F
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	by imf16.hostedemail.com (Postfix) with ESMTP id 0DEA4180012
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 17:01:42 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=L26uVGhV;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of liu1298662399@gmail.com designates 209.85.222.175 as permitted sender) smtp.mailfrom=liu1298662399@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798477303;
	b=PLlw2VBKDlwqQoKPDucTUoSc3+aJNGvNiaT7aLWbTtwOKqXQaN61Igua6Zf1MYuR3OnfOF
	eZ6TmKuycRXhGEyQE/IdGE3HrbRNXexOD9KPbo+J8IMWw00Bi/Bq3TMS7tbB/EGdR9zD3p
	JugjXEtqlhOwyP06em0l8ldZml966LQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798477303;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=rGyKIcQC5SXRisFU1EoK5jOqYaGYel0VBwLL6xhpEhk=;
	b=Nb2LerLN+6e48g7DwGQ7mQFTl9NTfsxMi7p7svkkpWXOrtZxBLC3AqUz8ivDyZMJ2NPEcj
	iW8PiD7eFVJufROFKtK6744pKi7gVJVlaUFZGtJZSA6xLFfY+H/t9b2jyV5NsYLXTQpURp
	wA66PBMKZ6ggth1L1hky2dA/SSTZS3c=
ARC-Authentication-Results: i=2;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=L26uVGhV;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of liu1298662399@gmail.com designates 209.85.222.175 as permitted sender) smtp.mailfrom=liu1298662399@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94b098d8ce5so433983885a.3
        for <linux-mm@kvack.org>; Mon, 28 Dec 2026 09:01:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798477302; cv=none;
        d=google.com; s=arc-20260327;
        b=i7SW0uAFzSZzy00ICuY/B552izlhDH1THpxBa8gSd1UAYfUR+XjBrfyToKUrXClGhq
         Qk1mdM+imo2Rw9PPb1x86m0paVTi+tAegOX56eEqDNcI4u+jGqc01lBxRGH83SuIpsfs
         Tmp4u5Gpj4nJbCXpgTWbh/QPrTtrv5DAWM/Pebg4irznvn8r+CwGIYMwk6TLjEH4oy5t
         79dXhFF1S8aMKpM0GsnEFLlPbl+mSRtBf/hI1R3AJCdtIYbGm2Ibk9rY4P3u0f/EZgfL
         kaB6q/GkNy21ob9ZT5nqeer0hPGuIimrScXu7f74XKHX6gdNc3Sx9knndQ/DEPXVIvkH
         KzYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=rGyKIcQC5SXRisFU1EoK5jOqYaGYel0VBwLL6xhpEhk=;
        fh=5e1Y59vePGE+RTowvB9iRQ8fMGePdqNiuNINvGBtQPk=;
        b=r8oIa6q4aUdCZ3gQfQVHfu/HFLJO9quO6LA69aAj5xG5UN/2cQ0eMmvaBj1kZw2EyL
         8QVW63f8A748pleF/HItpe/+pdLi5LFw2K0qwgTOqXuObB0DlOR+Bun85w0S83qoWCal
         JX4BRx/TS7Onf5MnyaRDmTQoMaND/DlF9qTeC6/WCppIg5LW2Mb4Hspb1nj06N1bB1oV
         lXUJMOfV1F2hKdrDO7VLEQCrdMYXN3mB8lGdfqxZdlEh64QaosiaUejsUpA0Slasebyx
         w5xPBRcJDod+p+/sxtm367d2LYtCC4CCiAFMXsa44cJqCxlW0C20XeWKd3EG7uC8ZmEG
         37Ug==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798477302; x=1799082102; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rGyKIcQC5SXRisFU1EoK5jOqYaGYel0VBwLL6xhpEhk=;
        b=L26uVGhV8ZTvjuMjPOJpylsNqyL9SPa0CFbVFG2Y/8R6ZHiDXMVEKiAlq/sNUSkAJM
         lmBPKNqQwtPmMJfDo8/LhKQTu516BXtzrgsXButb65BT5T8HD+FUg8/trWJ7eeuIGhwv
         QeboSbtUm8fxmPfmSIYUdxnnZ5q1+i9m5sRCglUovX+4zIXMofX1OeBiDUE38K8gzzvv
         DgCKx5W1ROHcvmxsgKQxM5RF8BLkxlqO3N7LL9BsM6U1Fiksusi7IqWUZTJlfZsFox8W
         mEgO3bFxo7Bfw3xXxG0reOPxUf3btdHjamQETKLE44iakXyC5wWELZDbFo31XxnoliX5
         ZROw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798477302; x=1799082102;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rGyKIcQC5SXRisFU1EoK5jOqYaGYel0VBwLL6xhpEhk=;
        b=izgpXxfSv1mErNKACH186UC3pGcdzh6R9z/+rBDbhy5UuXCAxs+ivc2NwWDajjLmWJ
         THDMLRR3QZ2Zp9HbOz+czD/kf6vHkvWS3wI7gMlTplhk682Cff8GnDmTylC3idpqQ+Bp
         A16aZv2B7kHNN9M7HVP11Nrm/mqhGasyRoAVOt6EqkpuQHq64Rpx5ViguOkijlAAVIkw
         GTjGbMqkwEM6VxPxFQRl1zVwa48jTfrWh/+q7GQiOXaHrG1Y71nmIl5zoK+xdiVZJwJc
         MEuSuX7M489DExekNSVyUhh736FKSjhBYs7XFRJ45ab1daefFcdRyw+jJlO5owwFg3G3
         8mkw==
X-Forwarded-Encrypted: i=1; AL+hErGpN87kdgJSqI9q8ySrWDWLHBELG9WFheX10fSbHbLhESriYDNBN6fa+wCe25xMFiU9jPc/TDJLFQ==@kvack.org
X-Gm-Message-State: AB4q+uGWAK2PS2T8Ar41xuOc/yNmMhlOYagkVaESSyWwQiyaJ/GyCwzz
	EIrhbp8ZGY/lDCMQhUs9HuGNgfQ6VFNlf9VdceRK7WkMA6ApYRoFLZYZjmr9lM6+eD5mbaYtPR2
	CoTE4Oj9tXCaBvpBJFFq/iF56SwbYyKQ=
X-Gm-Gg: AZFdTZeqhydKN+H9tzXtAEOOLVQWQ4zMVXMFBlKVP+b9baIi53JlMpsgp+/jOv0bbhT
	JRv+LRhgO6rhWnHxrNkx4vNzc5QY5ufbaQ4wR/d0jadMsIVPvfuJxoyqgja+Ax7MqFVqjolm6TQ
	eBpCj+pXeSEZLK6ob9egj+KvXcW8wb/Mi3a+FM/XOre4K5NpKVAPbEkyMrmHtYBS66J2KnXw6ao
	klJ1rDanxD5jO3+2dlWpDFxu9WhIT6gXDg78/EMV+rdgnd/xSJJ73QlZUJiIEpta7AukuQnREGI
	ymkKRS+rdksvJHgJ2/MhFMIPx4KU+sIsxHKxs69NWup7KTo7Kjp0/uKaqEb0Jf72oRpXDHJHLOt
	8G8bfo7tVg/CH0fvfSdO9X2Byyrw8O+31ywXjh17tyNWY8I4knkR31WaipQ==
X-Received: by 2002:a05:620a:4721:b0:95d:462a:5d0d with SMTP id
 af79cd13be357-95d462a6066mr1737821985a.78.1798477302016; Mon, 28 Dec 2026
 09:01:42 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 12:01:40 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 11:57:14 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:38:57 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:13:30 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 09:06:15 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 08:53:38 -0500
From: liu1298662399@gmail.com
X-Google-Nh-Sender: AW_J_Upay3XjaD8sA0YdoJrD1GnN3391hRQbCfEFKzF3dRdWLVE71LyckTQPQXQJu_xC5jD3xrX5CVhvZmgWp_tsJgPIzXC8bhCk-rwx90EWxV0B3ItwDayTIBVPcZlRG_ahtFm4LpYda8bB7FKj0sbxcmS0MzSDjFj1zQUrX5_cO5zc8KbZAvUaaaExxd1NTcSKvcWiW3nLCy1pyL_30vC3YE78mqkwx9ithxt6erWxKyZT2YdJt7qzj8exaGGUvIiBeA
Date: Mon, 28 Dec 2026 12:01:40 -0500
X-Gm-Features: Aa3M54rXOJg9Z4ag65xQxbqLBIW6XXWMZ7ArnRNw7JCh_edgsmYZ4lJcVRipaj8
Message-ID: <nh-6a77adac-269f-497b-8200-1169bfa299f0@google.com>
Subject: [PATCH 6.12.y] fs/proc: fix KPF_KSM reported for all anonymous pages
To: stable@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
	akpm@linux-foundation.org, david@kernel.org, tujinjiang@huawei.com
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 0DEA4180012
X-Stat-Signature: hzss4ogrgwd5o17i3rzdyx7pdk484qgp
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798477302-81784
X-HE-Meta: U2FsdGVkX1+QjgzKJ7a9i7YKKslyrdkzsgIfauUc9ZPIv2GolH9ycMscHtRaH8EHxeOdVD9diodRx6xSjItEYCstS6z184n94szW5h6oyi6RDmQ9olG03fzKYnVrgx86IvudpiMY5aZVINVqxwKmVqGuMxaB5iyKPZwkkSn5Vemd9QrC5QRa0FxxT9zilLNKPgIxmXUdDMa3adtiVlUG/3h9NBMEL/5d42finNycNEsXU356AQwy2dpEMnE0+n8WT8mf9xa13ER6FJfFnC3ftK78H1DaVozxUvqbkQ7IElnjmEr7c40qW4lsCuMtEmScScMcQwf58EmfWoLWseYKN6f/b/Q+ErimPYDf1rxaBU8aOCfk1vwLFc8OIFlCd4qbneJ827eBFD/pRAGhXnHcm5UAQRI+gvo1Ow7p9Bzvk2TeAUYNguZS1S/rZXQxjNB+3yyLa5H9TH6PJfBfcZmOOrKOu5y8a+qwMtYsUNK3VKbuPaimkB7xSxt6tkfMVYnKTM6gFfBYyZCQtTXgL/W1Igr8zppS5Yozx+UK4nm6yAyYL/3Mr6MrkUV/UmwKB8c8YAmMLBoTwo9d67ku/cspW/A+7PDauR+2MMgHgr6PU6f+xEhLQuY6bdppFALpRIaDDLWkbL9HJUApEX206qrtXSbZsIoUnJJOyWIzHa6MMeoBBVisMfcmCyTCBZP+KyLTQexGAXReQj8V9n53/FGbQ9yqHFBLckpB3SZ5nu7M86kXV6YM8YRKFVPwTsZqKGyi+fcLPqQrYobUpiC25MxXrGQZNFJFGC0S0wg+vj4+flVeeeCkZ1Lx47Wu4sYfwtvp/q885q0z+Gigp/r0UXAWT6PbwBR6WTi5hVz/wy+wpJYYs1DHhlf4h9LN+kRhnMrlh0osokTL0JpsBLL/E2kyYFdlAQhPR6KXKeGi0GSrZV6X+FaBGAGlPdDSn7cbRQralw6zlXxuKvpHWI5EROz
 7WRduv3D
 esM1DLo0i+O36BA2+TWN/yRZ3KZKvgH7KV5mQ0HkyeQD+hpw/Y3yx2U2RTTZUtHl8EuPiJngjVSaNo0X2j5BQ105ZXf9qRv8cwkdr1CqpThL2/E1bvLWz09nN+7DjNbfP7C/mmDUlrd+U1Q05Q4ZdxcC7YV71IcxwOYjVVslgiwJhs7t1CMJ/sIYO2t+QFDo5AmN0hO89tipSLtjkUKEmaYxkqtInI8dnl3HD7tPUU/+8Lbr15WVGi14qEA8/MAE9LKiMHc4D1dwMQszNiJdVY7P/x50JuLSCG1ppvQ2gA9GdtNkYZAoVbu5hVroG2w5lF2l858opPIQJ51guf3pR0waTwRFiM1Hx+VknE3Kgx1Twn/3FvDiZd+mJzOo3kw/9+AQHvf2I4f38S/P2sFESjOCBWOJCHAxxzf5VqO5zwGX4dXGVNNtPE30Rr8YWxwcE4o6oJL5Hc59HGgxvs40QIVpd7Z93Yxxa9qsDYseZL9+/ptFiISmiyGt7mE6PQ4fC0SW+0cs45vLp1EuclvbZtC5i1hwYhW9Q4zzM4egLwliTU3t6wchBkSEVplxrNNOdau+pv5Kp8Bgn+4iv5/e2OKTXwJXoOD1GM2ZpON9mSvcj+Z9TU6UR9X85Rq/tbwS+GnsO7OHdIli0aaucTgyBjOadkEYRsP4tbJZkCYL2PiTJvBsZ3802DOyV7LTMkRatwVaw6NjEUUh47EBfOlI8Q0f9AuC4qMky4iEt6ft4gwxlmGp3l5ZHwM/S8s8j0yf2bftGHy8DElCzsgAc31jBkS3TyDtzzx+1bsVFV+7uskZWosAL2bZRIeDHoBSzpqFNogFq1XV/bxnJeHWttnVFcT600pq4QJm6cQm1gzfHhK1zzgERJEbU9tNZuitxA3sCoSCTYu9K+x8NBosZd++WWI/csdA7Qo4sTeLbRVfeD3mTIhOYH9jJJN+4LwA///IItqAwiIvbjJE2/eLScx/gcyf1q0PG
 be0dIX3x
 iUvtULgiGWKiwWL1jp10cg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jinjiang Tu <tujinjiang@huawei.com>

[ Upstream commit 81401cebfc1598306b0a981b5f9ee5b58c1aac52 ]

Reading /proc/kpageflags for any anonymous page returns KPF_KSM set, even
when KSM is not in use.  As a result, tools misclassify all anonymous
pages as KSM merged.

In stable_page_flags(), if the page is anonymous, then use (mapping &
FOLIO_MAPPING_KSM) check to identify if the anonymous page is KSM page.
However, FOLIO_MAPPING_KSM is FOLIO_MAPPING_ANON | FOLIO_MAPPING_ANON_KSM,
(mapping & FOLIO_MAPPING_KSM) check returns true for all anonymous pages.

To fix it, use FOLIO_MAPPING_ANON_KSM instead.

Link: https://lore.kernel.org/20260629033122.774318-1-tujinjiang@huawei.com
Link: https://lore.kernel.org/20260626013252.2846774-1-tujinjiang@huawei.com
Fixes: dee3d0bef2b0 ("proc: rewrite stable_page_flags()")
Signed-off-by: Jinjiang Tu <tujinjiang@huawei.com>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Acked-by: Zi Yan <ziy@nvidia.com>
Reviewed-by: Xu Xin <xu.xin16@zte.com.cn>
Cc: Chengming Zhou <chengming.zhou@linux.dev>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>
Cc: Luiz Capitulino <luizcap@redhat.com>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Miaohe Lin <linmiaohe@huawei.com>
Cc: Nanyong Sun <sunnanyong@huawei.com>
Cc: Svetly Todorov <svetly.todorov@memverge.com>
Cc: <stable@vger.kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
[ jiawen: 6.12 lacks FOLIO_MAPPING_ANON_KSM. Compare the complete
  PAGE_MAPPING_FLAGS with PAGE_MAPPING_KSM, as folio_test_ksm() does
  in this branch. ]
Assisted-by: Codex:GPT-6
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Backport validation: In a 6.12.123 QEMU test, an ordinary anonymous
page changed from anon=1 ksm=1 to anon=1 ksm=0 in /proc/kpageflags.

 fs/proc/page.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/proc/page.c b/fs/proc/page.c
index a55f5acefa97..49c91b643366 100644
--- a/fs/proc/page.c
+++ b/fs/proc/page.c
@@ -133,7 +133,7 @@ u64 stable_page_flags(const struct page *page)
 		u |= 1 << KPF_MMAP;
 	if (is_anon) {
 		u |= 1 << KPF_ANON;
-		if (mapping & PAGE_MAPPING_KSM)
+		if ((mapping & PAGE_MAPPING_FLAGS) == PAGE_MAPPING_KSM)
 			u |= 1 << KPF_KSM;
 	}

