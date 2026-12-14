Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BF43E606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 20:59:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ewdYmgWd
Received: by kanga.kvack.org (Postfix)
	id 8C1F66B05B2; Mon, 14 Dec 2026 15:59:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 84BAC6B05B5; Mon, 14 Dec 2026 15:59:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 73A4B6B05B6; Mon, 14 Dec 2026 15:59:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 4F3556B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:59:54 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id C1EC0C01DE
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:59:53 +0000 (UTC)
X-FDA: 85543805466.06.8E1C854
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id 453D6C000E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:59:52 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ewdYmgWd;
	spf=pass (imf22.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797281992;
	b=6l9FI3ayDXkxGms224s4cEbxhYqsbfzKl9nyiNfPHisJa1+mHLvGt/Oe9debx1ljBh+9mA
	ArxCrIyXCwEX3MWUPB2fSv+sfTRRHDEsc63lin34gX3V4Ltq99Nk/k6FstoS28QOhHfdWh
	hFfDYr0eqmw02sN0U4PHqX7bKWXz+oc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797281992;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=tGc+cWDL81GrB3s8BqLvRxCW/WxzO0yipJW445l71zQ=;
	b=Naohm/dXv0056YphPBLoGHIv+4i6WkY9r3MmB80nLPkV6bbOVgxXvlul463vTi2aYeq0lv
	eAqDDW1A6MHVdF/axiFt080hnh4BhQ4DMctE/GIB3RpAV+6zJRhyyCaGiqIu4TD60TQG0t
	oiOtGJvO2LZjVTNDFQV1PzSLUC+he7M=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ewdYmgWd;
	spf=pass (imf22.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AE69A611E2;
	Mon, 14 Dec 2026 20:59:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF49A1F01564;
	Mon, 14 Dec 2026 20:59:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797281991;
	bh=tGc+cWDL81GrB3s8BqLvRxCW/WxzO0yipJW445l71zQ=;
	h=From:To:Cc:Subject:Date;
	b=ewdYmgWdxEoygQiZM5DdrAZiX/6IdqfytivrqG6O9Ifj+2/58du85DRgSSxieizhG
	 Q3arVlfvnDIy+MyGRzjn0aVAJ1XhgNY1jKN2u4X/DEuATVb0KUWQ+NSrmG1LXpO60V
	 Fd/XmzAy1Ip9y7wj9AJI5Z2SQW7auNNOQ2VILS6HLjtGzfjC7NVm+goKTcaWRFlpMU
	 FA4Dxs72QpwZMJTDmwg97F8G4WXCbNTmmLOxk7BNW8pj84rR3Pjd90IHFXOr8th9Wt
	 8GSjfffTOoa0sRyJDvwzChynUDNJKhn3pAGJRROep4gx26doT9W1jRuAgh+IzuzPq5
	 3Awn029KWNerw==
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
To: akpm@linux-foundation.org,
	chrisl@kernel.org,
	kasong@tencent.com
Cc: shikemeng@huaweicloud.com,
	nphamcs@gmail.com,
	baoquan.he@linux.dev,
	youngjun.park@lge.com,
	linux-mm@kvack.org,
	"Barry Song (Xiaomi)" <baohua@kernel.org>
Subject: [PATCH] mm/swap: update stale comments in get_swap_device()
Date: Tue, 15 Dec 2026 04:59:42 +0800
Message-Id: <20261214205942.73554-1-baohua@kernel.org>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: s7nfgagfpkbdnwgqhbwi31yhr63an77d
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 453D6C000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1797281992-379609
X-HE-Meta: U2FsdGVkX1/cOmrlZ/nS0vbYa6IdRcuZvPg1ldrzi5vtNwL5VU7qLDINA23lhFGBK3w6d7sWVWclcYLcKZ/Hli+9nIwFbOU+xNtO8LR4EHLC0tYQpCX67IFrL6ViOa/Tg67cj0AKponDVFK+uPumMzib+7NRRQyrZwWR+KR4vlC7H6udtE4tnKaX1eHUYqWMI8mdT7RfkTqa9CChKjjBEw0wWrDyij/cj8vdE3I/NirI+rHuGlGJtHAOu0DkvLS87IIAeAGULEYLCg2KN8p/12x2cfzwlGN4XA/Lm51BKh1tlM+moTBW7A4MYTVUSIDBpKS8T3Uef0iF/hkmO3YV3mlqpp3m59qoKwfQfGue9KXthR1TkHzMfXgr/kFSn64u9+ITNzQthKoTAGSkxmispB8q98ZB96XlpiqNMYh9qbSJ5ZskYOyD9R7FpgQts+r9CC13rNNDdROO561ZarC6ZcsivGcsz3L1LJLSMEFeU5k3E1h4zE50F/rOe6AaCYfsKMqWwv87MU7VzwvL8aITv+G5DVqww3hBPGJDmwFwHhITpjCNMFIj8Z64zCTbRR6l0NCsI6f+DddaUX9+Qq9cJ3FkrXQaraEUpI9g7wB3oyBk0Fw/T75StEHGu8elRnd5KBa4GRNNib+6XkCJUfQf/LQVEPgGV62kQ4Ay6EUjUBJygqnOViAZrOeuvAsOFQVosCYciD2lyTxFParx1I0y7svNZxAyRl9jGQ/gY17AG/IJjRIfyY3X6cuxOvW/yw2YeGOwCMK29xVQCpd7mmU8cJsylbfbycy6F+OrRGj3EtLQ+2bb4NlkBnQAtSTcLl9R56I+eYYpBNv42hQ8DxJcKTiPXSv3x0Bx+r0na2g0C1xwcHVMZF8dg+4MBUdqPdhbld96c17GEk+da86iZTskD6K3wO88kzphZuaQG/TeJENfUyJWttYOGXx4++rRfs2N6yKagbfGWbz3GJoH8cr
 hH2HOv2b
 btWm5Vhg43oc6vDROSRikVuEFCABXoDRz+pz6yvAAseScmV/bbtpmDZEdi9+xB0ThhUJUH6FyfRP/KX8FNJBgQDAM3qhpMJfeFZTDqdiPNO/Z1wvme+N9mGgfTxeaBkH+/BAbb9AOvlE9NZYD12eJ5G1Uo8HyKvtC1GJfGV3BUDoJotsCUYRTabxEbI0vvKSJXWd4HKEOqXGDtQVKx/Z3MX8qsaCGp3C+Ux0Jne+vYInesohGqAc6IeKAqUiR2Q5rBVsrdtMYI7ecYruRetHNlF5oHisxdX2tnAqNHGzSoNxmZcZheBl7Y70ZaMwYiNGb3pzxtDx2kI4iRbH/HaTWLm/r1mZ/Vtd2FObEzEJJnPDSdFKPQV/0S4i3na3VfcT3G9F/y+obv4AwFVm4aqFQbnpSyVpR7qA/EnI9bZOxavK3C1wfSodXO4eMCHZ+0b84GuQS3fVuAjUU70eDXerTBZ8Puv8YgIQkPvfwydube+6CDrSQXZ/AcLNxCHlZw2vgkRxz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__swap_duplicate() and swap_map no longer exist. Update the comments
in get_swap_device() to reflect the current swap cache insertion
path and swap table implementation.

Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
---
 mm/swapfile.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index bad1e45878cc..29a53951b628 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -1950,15 +1950,15 @@ void folio_put_swap(struct folio *folio, struct page *page)
  *   do_swap_page()
  *     ...				swapoff+swapon
  *     __swap_cache_alloc_folio()
- *       // check swap_map
+ *       // check swap table
  *     // verify PTE not changed
  *
- * In __swap_duplicate(), the swap_map need to be checked before
- * changing partly because the specified swap entry may be for another
- * swap device which has been swapoff.  And in do_swap_page(), after
- * the page is read from the swap device, the PTE is verified not
- * changed with the page table locked to check whether the swap device
- * has been swapoff or swapoff+swapon.
+ * In __swap_cache_add_check(), the swap table needs to be checked before
+ * adding a folio to the swap cache partly because the specified swap
+ * entry may be for another swap device which has been swapoff.  And in
+ * do_swap_page(), after the page is read from the swap device, the PTE
+ * is verified not changed with the page table locked to check whether
+ * the swap device has been swapoff or swapoff+swapon.
  */
 struct swap_info_struct *get_swap_device(swp_entry_t entry)
 {
-- 
2.39.3 (Apple Git-146)


