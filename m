Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CA8ED606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 01:21:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=aH4BHLUN
Received: by kanga.kvack.org (Postfix)
	id 1FE4F6B00EF; Sun,  6 Dec 2026 20:21:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1AF5A6B05B0; Sun,  6 Dec 2026 20:21:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 09FD56B05B3; Sun,  6 Dec 2026 20:21:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C965D6B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 20:21:56 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 2BE59160885
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:21:56 +0000 (UTC)
X-FDA: 85515435432.27.B7083CE
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.49])
	by imf21.hostedemail.com (Postfix) with ESMTP id 60BB11C0003
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:21:53 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=qq.com header.s=s201512 header.b=aH4BHLUN;
	dmarc=pass (policy=quarantine) header.from=qq.com;
	spf=pass (imf21.hostedemail.com: domain of 847807867@qq.com designates 43.163.128.49 as permitted sender) smtp.mailfrom=847807867@qq.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796606514;
	b=ARpfNKDyXDXnte2zJcCGiNWZn6tY1gH8ncVc29+CqGtzgeRUl1GjEG9lmC16ee4Ys9/xre
	jBDXFaCMLu2glH4zXhFwijPXYXPg1qltBYlMh6G9apkHnMBV+L60f3fCJ51MKcTzSTWdUF
	eAe2KBAn31d4ZO/tYJdtNpdBxn/MEk8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796606514;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=KSYI16gbx8EiaTJyeD0pxjha1NeutjDZYOShj0SGnD8=;
	b=BwZot+zKCJ7L3YJQUv5Mu0MXb04QnYn51R8+JOtaSK3fd+QBHr5MHDz8JSkheAlOxfbFXX
	nvyVy+kGe7n2Nfbp/8jzHyYFLulNQsnNmriNezsDr1j/lBrr43k5BDE0zf20Ko3suQEoRJ
	/tpxP2hp+Wsf16J89qq7wQz88C8Vbvo=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=qq.com header.s=s201512 header.b=aH4BHLUN;
	dmarc=pass (policy=quarantine) header.from=qq.com;
	spf=pass (imf21.hostedemail.com: domain of 847807867@qq.com designates 43.163.128.49 as permitted sender) smtp.mailfrom=847807867@qq.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796606506; bh=KSYI16gbx8EiaTJyeD0pxjha1NeutjDZYOShj0SGnD8=;
	h=From:To:Cc:Subject:Date;
	b=aH4BHLUN8skvWaKnFxF8JHhQsG7OkazAYwYcK39/RhCf8OhMBmhxVo9ZHxwJyVrrm
	 FZ+bydAhOVu7RcZyZf05zf9xyYHN8Zw95IxWrd+kUO1o9USpHa1MxYbJnKQXDWbE+V
	 ZPfHKjTqal9OZ6c6gqN6EVJm61+i638v18aGGl6s=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 56C294AD; Mon, 07 Dec 2026 09:21:44 +0800
X-QQ-mid: xmsmtpt1796606504tnyn2zlji
Message-ID: <tencent_D4C4B42648DD43A47D5802E41B9BDC70E909@qq.com>
X-QQ-XMAILINFO: M07Ulnfy3VHK3USlY4/MIBiFoSsf+0CnsST54c8OPikBRhP+PJRA+AFPiloD/f
	 ksnjRQEsr66udHrt1QFpUSp6Q2pNjClWdI678ycZu7jxnip+FZpcc9r1ysdA7nRSx3qvK8hrWdIh
	 haDXbTYbSOgaU/7Bi0BPKOodF9BMiSg4R6hwqmKkiCmJg0AAy4MPRiy46lvr7BKXwlfLdgLgzDVw
	 cKnuG46DSvkNqa4+OebpEmnYAOtiRHPEkQYtMdgZKhi+twqpW2H3c9VR3WmUMoHzuFEfuiYPdhkI
	 zpK7SrMvPPTdLERewVqdIlqNNnJV6GtbKcpz7LE/d08S/Aet9W+ia/90Tbfyq5421Ub6aKKs4JRF
	 znel7/cqh+wN2pe7QA6i43fsjZSPocEJaIdBePrJX5CKWmPOGgcev45P4AEgdQpFhs7MbX8jIcE3
	 yqljCTEMaatuk1hkUrQz481u4iP8ojprpOU+loLYdoqd7L7Ky30HyvuHe8hMJ3Su7OPJRIVsr1+Z
	 qWV125Tw/NX6vK2MiPTMYCJDB0D3vh0o/nZ6m+lUhOcOu2ShCArKgIZfnlXJA6vVQwqG1th7Wteh
	 cBIKIjd+a0sWvKuVGOGU0ABGqqlr3lqlAP1jHBF5sTdxbQBJXo/nwV8CE3jInVEHAk6FLD3BqKY3
	 CYPkhJZXTvG8zHaxS3x4F1USf1SVXjIah1DPV+76XRr0GrSDitWKcXu3nQKPUhnhNs1V0icD0ZTz
	 JrYYLZDI/j3Eqwh2qurPVBGLF/5O9gt48257YIKJXQqJdJNpyNMK4IrB2CtnOsjDWuFcBuXls7vl
	 AeqLCweNbpNo6OcKS9IVRhC1o8hTaor/lBHbXalFlcPaZSXxw61c2DFfOx2xq+G0H85E8LEs304K
	 U/vjFFifOOCdC5wSh+Ev57WPBIkMUNR0Coj5QWxiHO5KAg8hX8hLIxPtAHGUQKIF+ugBDG5TqmK2
	 XSbjDw0/DZL1Qic/GMn6iVqkWuh2xiickRzywUMpo0dh1UHZOE9I8DEdyBDlV+NeU84sbY3Hf29c
	 DDhaE6pb89t2P2VVsK0nIpjMWOWaxrWTuk0sfpLWdkAk3oYDCy
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Shuai Liu <847807867@qq.com>
To: Matthew Wilcox <willy@infradead.org>
Cc: linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	syzbot+cc64b6bdf649b54047e0@syzkaller.appspotmail.com,
	kernel test robot <yi1.lai@intel.com>
Subject: [PATCH v3] xarray: add READ_ONCE() in xas_find_chunk()
Date: Mon,  7 Dec 2026 09:21:43 +0800
X-OQ-MSGID: <20261207012143.2635005-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: gspu3xcmcf8mxxfnt8c67ooh4ke4bwn1
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 60BB11C0003
X-Rspamd-Server: rspam07
X-HE-Tag: 1796606513-337427
X-HE-Meta: U2FsdGVkX1/xinrWDALu8Sw+woGfCRmq1WEzRdt3Cilhpsf1HL5DeWE+H4HaQe98nhmjAGDEm9Koweked9ZNvktFR0TI4VuGBkXXhudDiEZCqXYbLgTFF2JkyoE2EirI4pb9wZ3eHiphlTekhsLNMGeLNAKs9/Q+j25H4vsqtwQ3jkkZ97wPOb1rxAckLkdhYsu9QExZys86Mtj36pcvKEnZVl2UJBb2nz3omqPHub1OmfDdtJDLXXBAKKQ2ppWQJD19cZ2jmPwW19LCLaG6PdZR2aC4JonHAHvPDpjCAi+MH0XVJvpla2oWk3cb1W9o+r3KdfSP7gWDsHHTK9fjMrdeit8NjgERYsCHCpoMAU2a7Qqj5UqlcVz5aU62wAqNZq9PL/gjTf7nh9pBXDq3M1vWGkCbxZ7agT14ooIDt94X+bo8S5rOYkzVBBcFu6VLdd+cN8Fu4krWYLZ/C7h3pMQX7uXoGNjhvMnlGMvG6e4I6b1W8YZPRZhIagcJ6ftbkZVsTH5u6carM/shp+hICGjKtSA/QI+XprbI3FyB3oyRULBI4clUD6UTcOg4miVuIIIzKARE4vbPyHEDjgti4f6daLJrxw5iufQuw03Et9KPd5E0CNLNGt10GDdoxqrlWleE0IHr3hEVsx2odPMDgo/fH31ABvsEl5IfsTy/5fXo0OEmzoh7CRgAcc/Qec3AbW6dr8lHswzvAGWGfqzvmRrGWIeQOvQKSE2gNxKvQRw81ry0EV5OeePJ59H8cpPEIb3VN079UykLB7oT+tJZ9RfJzpgeYu46+BkjP3pF72cnfJpZXvByWOUfST8NV1KvMrdKUxOpksqsuVOLbdh4D64UGwtWS2sPszU0hV23Zm7dNKNJCti9RCd5ygbfA8zvDIz77kCd9jTpmPtN990FRl8AczlJbWYFJzSqXxpQBKyJN8XuZm6VbeWwQoF0NzltD+yrI/yBi6kKtCBX49C
 EL9SFNN1
 cZ6pyiPndlC2dSRevwOI7N6YQeJ1yFXu/JM5i33jak47NnaDMDaLBVJM0jqqfNoZ/CUd+7hq1AEegd48+2xtlG61fWQrPWxcDOxmBrOAY9IbhPpWVGimuoDVKi7eUiMdeimvEPgAu6idsvtg88p7Pxbwdg0M4EzZrF/2lZu3gYauUZAtKG02GiKtHd0jfqhzwen8P10hSh9wAZZyMpqPpkW5Za0VXQIOq0wyaNhN8C+Zxh8ir0Zhy7ploW9s9Z8lgIDge8UVoGDZYz2UHW8xT4zRVcs4usjJOCyHR7dOWmV46udxfbPGG9IbDu8cXK569Cwd0gonluz/tJifanVWASTwJKklC/02k0xne3uw6XwK+ocVTs4HV/FvSog9W7xPU+jePFlbrfHGgJIgIJKLmYVPRT14snQHHgxFIsqCL5ccMZ4ltqAL7+ijzLOtVDQBvc3O4kuhQPAMBY7pYa9+ZnEKOACFUgKDRsQ/G1Hh3Mw0jyIx0GxbTwX13yzFbsQeOSHC6RkxKdtsS4J7J7AzLrh70TOnRIWQ0xZLK5WN0ey2cIWB3iFOTS6xN7vVQNHhnXdVE5usmcWNWvkgSM4NsVmw7KniUROTPS5x1c19Ku/pyMznj2a4sFBUbOZpaVvcho6cOfx3YCQtZJMJFUAoQhzDK7tXwaCGvmkQZ9PphkF1Qm+4UldjyZVO9aPmWlM1XVWFcLW86PRodfK4yiH/ojoPu9YWs1KfnO2oG9OPSdRXjT6XkgKsxRYCD+wa/QXiYxyd6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xas_find_chunk() reads xa_node->marks with a plain dereference while
concurrent xa_set_mark()/xa_clear_mark() writers use non-atomic
__test_and_set_bit()/__test_and_clear_bit() under xa_lock. RCU readers
in xa_find() -> xas_find_marked() -> xas_find_chunk() call this without
xa_lock, so the plain read races with the locked non-atomic write.

KCSAN flags this as a data race, and Marco Elver notes the failure
scenario is worse than benign: the compiler can hoist *addr into a
register on the reader. When a concurrent writer later clears a mark
bit, the cached stale value causes xas_find_chunk() to keep returning
the cleared offset. xas_find_marked() then loops forever looking for
an entry at that offset under rcu_read_lock().

Read each marks word with READ_ONCE() on the reader side and scan the
words of interest inline instead of passing the marks array to
find_next_bit(), so the compiler performs a fresh volatile load per
word on every call and cannot cache a stale value across iterations.
The multi-word path works word-by-word without a local copy of the
marks array.

Fixes: b803b42823d0 ("xarray: Add XArray iterators")
Reported-by: syzbot+cc64b6bdf649b54047e0@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=cc64b6bdf649b54047e0
Reported-by: kernel test robot <yi1.lai@intel.com>
Closes: https://lore.kernel.org/oe-lkp/202612020910.b06ad2ef-lkp@intel.com
Signed-off-by: Shuai Liu <847807867@qq.com>
---

Changes in v3:
  - Avoid the dead volatile loads at chunk boundaries and the 32-bit
    out-of-line find_next_bit() stack spill: return early when
    offset >= XA_CHUNK_SIZE and scan the marks words inline from the
    word containing offset, each with READ_ONCE() (Sashiko)
  - Reword the commit message: the parent commit's
    find_next_bit(addr, ...) already covered all XA_MARK_LONGS words;
    the "reads past a single word" defect only existed in v1 (Sashiko)
 include/linux/xarray.h | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/include/linux/xarray.h b/include/linux/xarray.h
index be850174e802e..2754013fcdeb8 100644
--- a/include/linux/xarray.h
+++ b/include/linux/xarray.h
@@ -1743,20 +1743,28 @@ static inline unsigned int xas_find_chunk(struct xa_state *xas, bool advance,
 		xa_mark_t mark)
 {
 	unsigned long *addr = xas->xa_node->marks[(__force unsigned)mark];
+	unsigned long data;
 	unsigned int offset = xas->xa_offset;
+	unsigned int word;
 
 	if (advance)
 		offset++;
-	if (XA_CHUNK_SIZE == BITS_PER_LONG) {
-		if (offset < XA_CHUNK_SIZE) {
-			unsigned long data = *addr & (~0UL << offset);
-			if (data)
-				return __ffs(data);
-		}
+	if (offset >= XA_CHUNK_SIZE)
 		return XA_CHUNK_SIZE;
+
+	if (XA_CHUNK_SIZE == BITS_PER_LONG) {
+		data = READ_ONCE(*addr) & (~0UL << offset);
+		return data ? __ffs(data) : XA_CHUNK_SIZE;
 	}
 
-	return find_next_bit(addr, XA_CHUNK_SIZE, offset);
+	word = offset / BITS_PER_LONG;
+	data = READ_ONCE(addr[word]) & (~0UL << (offset % BITS_PER_LONG));
+	while (!data) {
+		if (++word >= XA_MARK_LONGS)
+			return XA_CHUNK_SIZE;
+		data = READ_ONCE(addr[word]);
+	}
+	return word * BITS_PER_LONG + __ffs(data);
 }
 
 /**
-- 
2.43.0


