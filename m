Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 348CF606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 02:51:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q8mXr+tA
Received: by kanga.kvack.org (Postfix)
	id CB8FA6B05B7; Mon, 21 Dec 2026 21:51:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C90306B05B8; Mon, 21 Dec 2026 21:51:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B7FBA6B05B9; Mon, 21 Dec 2026 21:51:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8E0F36B05B7
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:51:15 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id F334716019F
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:51:14 +0000 (UTC)
X-FDA: 85570092468.14.35412BC
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	by imf13.hostedemail.com (Postfix) with ESMTP id 3560F20006
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:51:13 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Q8mXr+tA;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.170 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797907873;
	b=UoAmR1fPq5T8pOHHOqb39NZZluGQ9091THk1GEYfWNbZFI1CqBYhq+AsQ/+5vwA423E7vi
	ki8F4eA1oYNLum1+tTEk36Bi0Yd+fw7bGwlYcNDB25vTu0cXyhY1p4Vrsf0wN4cmjI1ljT
	vJadLHi0x25F40GrIvCduL+r/R1OOWI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797907873;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=asSCMC+oHLkKhSPH/D80tZ3G0NAOr+NAkyiikSRYFVk=;
	b=IynwpUMIvuPgWftylNltA5fVwgxh2F6mLdm0/ZVVKLKAvzTVo7c+raCbY2ok/2l9LCT0Au
	GVeRluIGmuqrt8DWgfi31OTxVFI5gUmDFqFt4EyPLtjIuQGTZjx9Bxzf1xun5Qy5n4W3l7
	CucYpQdNAUcct9fObCRMosPtpPCDhVc=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Q8mXr+tA;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.170 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8f24950ad78so181197b3a.0
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:51:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907872; x=1798512672; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=asSCMC+oHLkKhSPH/D80tZ3G0NAOr+NAkyiikSRYFVk=;
        b=Q8mXr+tAOgn1/6yJaDrme0NBslQ16h1VWulQA4/DQlLfviac4vDnh4Tj95+11xC9ur
         rTGmVQSMaBXvhTdGx+9XPnhCo7rOGLyW6q3mwzP7eU2fvIC4Q/Iil7P/uivBmK7Sl5S9
         AsGIipk2ZXw/m56Ng2lOe4zffgjk+Ahn4Kr1+7kgyns3UD4O6/7UsJP5n137rrKqEJeH
         M7HyOMtn7gF3bZPD4nuzgcu5xQ8BGO1XU/cvAFi8OL9+NZfm5MmiOeynnLN6II+wGX3W
         3Ob6xxBjmqXj8wKHFAxNjRFjg8+5APv1MIaK8f3xKaGhCKT3wqqxjyPma9YSNPwyTVb4
         91EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907872; x=1798512672;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=asSCMC+oHLkKhSPH/D80tZ3G0NAOr+NAkyiikSRYFVk=;
        b=O+7OC/ahakL1KvG33DDXs556mF+l1bR0DfoJo1zqLSulZ3+7qNrJbsmTAU4Xi9BMG8
         bb4nxRhX5sIOMuec6JF3K0ir6Je1WAZzcbEFRU0y7JXOIkg1jOkVBuiIctJmW/pvUqZW
         FCZoDzPqH2nDK5oMW08PDbVnvTPfqeFTZLunHjPM/oxLl2Eli/nnXqscTlGhLNpvFqE4
         ujhU0PqkPHhYengk2fdrEMsjlPN/Kqqk6BomT74TR+jxAWXbuExZIGP6TYywD2+aQKPF
         sAvF0v7pOPXHyJO79eKbyaKHjIS9WowaZ9aKUi0ZQCPptkNR6Q/UrHATGvVfxAuueb17
         6gjg==
X-Gm-Message-State: AB4q+uEhkfJy5oBgf8Svmy6HVbxJHvISHblYXnBuOkCMJ9ezf3J33Izi
	wzpcAqUWXf5Yh5xgdSCFEzWmPozLbob85GQlznDeZbbCWm2ve3I0KsP8wqUZoWAmeyY=
X-Gm-Gg: AZFdTZdxe4eNFdvsitSAsMOq73NQVDxuXCco8Yy35pacELH8CUFqa7NWmH8LUrsfy7P
	I6RyHP6zzGnfyoveYsHLgkl9L6FShRhInWvEhHZyJVPt+fjKY6jL5RO8p+pmJmb4fRpkSxvVoSE
	5WZksL96OMfOacLfXi9Sjg9nK0+aC9Cqihn41SqRCPR4rYlqFfGuz7MoiqAWzy/xgTtazUzTAbY
	C11Jdp/N6AAZc7ez4vqQGm+0IwlrayPB8uD7zbaQCWoMbDT7kwIRN5g0lr7EM/fZkWpYFv0zSdm
	d5nyTiqJaEN8voVNcWEe53pKm8oE+Qo4XGnfoFmd5jNgwjlnfvwq0lexFohN5zkXGOkLVSyhdmN
	NAz7xWTMM6QezKriBPIDxSXgL10JNJEMJ/C1WGOtaEEWg4pus4b8GkeLeMuzOB41e8lWLlGH5SQ
	DWlVKmZonGztekKP3/JDkStepAj6YhuGFdCj8Pquatnx5/1Jm+Pu4w8b6Hq3wPxbRC8lW2OpVpt
	v5pOyyXco1YuA/+UI+BT8m7SXQUWFj4aAYae8pX7aEMVMoXCT2DdD0wWm3nstcuxXvTMHqAkz6F
	MLzeNphZy/PVqmyto/PdPO13k8Ui8gnDjw50bZy/D+Rkqf3oPxdbAle0wQCiZhJKYMXkffxFI/M
	lHbxvvtQ=
X-Received: by 2002:aa7:8886:0:b0:8f2:3438:5b3d with SMTP id d2e1a72fcca58-8f274dc5ef0mr601742b3a.43.1797907872052;
        Mon, 21 Dec 2026 18:51:12 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.51.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:51:11 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Kairui Song <kasong@tencent.com>,
	Jihan LIN <linjh22s@gmail.com>,
	Kunwu Chan <kunwu.chan@linux.dev>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [PATCH v6 01/15] mm/swap: remove unused parameter for reading swap header
Date: Tue, 22 Dec 2026 10:50:41 +0800
Message-ID: <20261222102026.16f384397572-2-lianux.mm@gmail.com>
In-Reply-To: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
References: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 3560F20006
X-Stat-Signature: owrrctbry45ijwcty6o51isaxkiugbpw
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797907873-208634
X-HE-Meta: U2FsdGVkX19RHUTUV7vagCJyD5Mf/+d5o5bROs88MfB+POvNURgPY0Xo1rtx3NLNXhVkFONsKTjqgxfA7NJTfHHoWl+UyhTmwh30a60q8j7nHbs+gBvdbHIJXkj3u4nAT4F4P7eDVhdNRMMWt08gqL9NRRLbLuBalpOHqoMnIAsUoz6yEbntM1XSMBMeTnTM59zhuqyA6MgAo6RZyy4b4cxfhEql8kHk8AtLpE1B5Gqzsat9bzRX6B7vwXsDcaFPsfZm9xRho7Rsza2BY/buLPLlos0xHjs8DrghnQQrGdNrIJYbmhKAnUhbSNZjyBf2f/VLZyBe0rCjxk+9PlrMuVIXp4FmdeVbfZXOekBUkmAwAgY6T20oOmYVpNO2CkrKkCwwMmmQJ4hQ6YTEFJTt/zHqyKdU74Z8pIMSufKTC7ADh7rUsYiVw9KhoDWR5zjZ+OdlBMck5jq9GFsws3MvUXdesLG9sDsXPMewaP2VZHXcdu6GhIK40p6TgBcXQj93ea8YbDn9bu2cl7mswr5G9zA+/wEIc9oQ1YwbPx1auNbaKtEggzvni6Dy3yH1p40ZQBZFW75gZYDpNN2pkpCcq9XB63KhqOmuU3siiK5F5fgCHbNCFBtTk9zo0f9B7zji8WXNhKdKFepz3EO9MGahZp0OHzqx91Uftp/kg0nMJzjD893bnNdjh1duLou5VefRyqLxJ3nm6vm8EnfOTuMNemhG665sOlVUqNG+zyNQw4XHyhFARLbXN3iFvRhZArMFoiqI//Ks1oIFrOz6bXzOEQ+8E+ikyX0x/TuZRyz5T2br8gH4HRmqER6+FkBK5BSK6XPnQ8uk7OudyfbftH2bH+BSgtGRPTz5N1vMqzfT/ncmeTOy1Dk8zHC6l3iBURCMmvo/hUN/UFn/aOi7eDyEqLlIv8+rGDgZGH/jfAHuvLUKkMnkBy7OpbNq0DMlfXXjwXW9T9GoLDVvbOaRFmn
 3gcR1UmM
 tbHnU4vTVp/7/kqbf2Wpo/yVC0GY045vDLx7bMObNFvcOyEzMHrOYfbuJIYMfgeT7BjEZZpzr8qT00HibMFMdCAWsg6RHkXKa3UfVrCV3ws3RrqIhkWyBNQdUt3uNmpiM7MXOry1pTMGJ6XwukMHtFtbfyTc/JVaFCeSS+pU2+vkCCVfcAL7Tj2elRPIqOS4pMFom/q5694RqCy9sJCu/soAIKFd5wN6byulx11he1byvo7bDcug0h1jF85SffHjpFdSRpLFQdn9uNlcmdOTcfJ1O7FC7dfvJJLaR4GLexaWZi5x0spfBqwxfsRxxtEscewV4onp9JnJzNfVzyl+iNeEaPwmhHec66WcDLWQ37HXKbRkvZ+OE75FUZiax73g9RgMRWGuaUAJChbUCRURs33F+VK6pYCQ+CL3WrF+e8glhkLA5ighQ2ih2hUSILlHW+NMg3jsJmI9ZlZjTXDKOLhJwMWoMSRzDPLaOlhwaZggOmPNcgDYPbBqSUqom2NvU0/Xy8uJtEvOTtHR3SBCX7urEdcJQz/vNdsWS1LQHTWjgo266NZQIjftQI1YcjhKw7vHEoqDdbZUWLdbgonbfiR7N1YU4bZ53nrUEkSn6gBKKUmZxGwXg+olpX7y7lVH7PxROyaHN0pP25wkD6w3a5jImk17cuBI4MBUbf8l19FwU3HmdJXTrm+ei0//EFVLtnrDIu1uYzz3q5YTGYt0DeieUMH3VH8+P7Am5BUeJL1rl6Qr1nRHKv8TfDLhnUTIzWaoL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

The swap_info_struct argument to read_swap_header() is unused. Remove it
and update the swapon() call site.

No functional change.

Signed-off-by: Kairui Song <kasong@tencent.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
Acked-by: Chris Li <chrisl@kernel.org>
---
 mm/swapfile.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 3c79ff7f53ff..6139f90d481f 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -3631,9 +3631,8 @@ __weak unsigned long arch_max_swapfile_size(void)
 	return generic_max_swapfile_size();
 }
 
-static unsigned long read_swap_header(struct swap_info_struct *si,
-					union swap_header *swap_header,
-					struct inode *inode)
+static unsigned long read_swap_header(union swap_header *swap_header,
+				      struct inode *inode)
 {
 	int i;
 	unsigned long maxpages;
@@ -3864,7 +3863,7 @@ SYSCALL_DEFINE2(swapon, const char __user *, specialfile, int, swap_flags)
 	}
 	swap_header = kmap_local_folio(folio, 0);
 
-	maxpages = read_swap_header(si, swap_header, inode);
+	maxpages = read_swap_header(swap_header, inode);
 	if (unlikely(!maxpages)) {
 		error = -EINVAL;
 		goto bad_swap_unlock_inode;


