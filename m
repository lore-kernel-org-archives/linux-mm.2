Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 16158606A321
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 08:52:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=iwwm1Pb/
Received: by kanga.kvack.org (Postfix)
	id 112DC6B05B3; Mon,  7 Dec 2026 03:52:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0C3B36B05B4; Mon,  7 Dec 2026 03:52:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F1B0B6B05B5; Mon,  7 Dec 2026 03:52:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D386E6B05B3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:52:55 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 727C3A862E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:52:55 +0000 (UTC)
X-FDA: 85516571910.05.43404E3
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	by imf26.hostedemail.com (Postfix) with ESMTP id B51EE140004
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:52:51 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=uniontech.com header.s=onoh2408 header.b="iwwm1Pb/";
	spf=pass (imf26.hostedemail.com: domain of zhaozhengzhuo@uniontech.com designates 54.204.34.130 as permitted sender) smtp.mailfrom=zhaozhengzhuo@uniontech.com;
	dmarc=pass (policy=none) header.from=uniontech.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796633573;
	b=sAuEpX+ZA5o2KKaxtup9bp2jdfCkPOTTrmNayr2Kcls4QgW6gvt6w76sSMyThRiBVt5WMq
	6nk1pp9NQe7h29KCEFJaGtW9VnysEj1u75Jc1BFNmSC4+aWqBgrx+cxrxkKtuuYXNdtfY2
	vPPzMGL/migVU3YAVKjgQvP7YKpzwFc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796633573;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=mEQ1AtQTzZkfhtq0tV0D56CfBhY58LKyxo3kL8GBd9I=;
	b=Ph7ZutM3ZQwDoQqWLpiGZ22CRC1Cde127AwYOXVXmG8X/Z6EHRBLEjoSJzcQU6tp/seSfz
	BdHYUmJ8t/pqGSSK1jDqCjeJXa89Mhl6pY/7vOwMKWSczAMSkEICTSMDE7xdAzIwmeYtb2
	aHXYYWjdBnOkxY3wcDcguwYN6uIbdps=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=uniontech.com header.s=onoh2408 header.b="iwwm1Pb/";
	spf=pass (imf26.hostedemail.com: domain of zhaozhengzhuo@uniontech.com designates 54.204.34.130 as permitted sender) smtp.mailfrom=zhaozhengzhuo@uniontech.com;
	dmarc=pass (policy=none) header.from=uniontech.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1796633546;
	bh=mEQ1AtQTzZkfhtq0tV0D56CfBhY58LKyxo3kL8GBd9I=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=iwwm1Pb/1Mjoqi1b/EEzjQwSB3nz9oMXTY7RhrjEgBi1Vteineu62U2/PebpgTcqn
	 eC94rUrOpfdYeyv0Dk0Xt3Tn23icZTK3vEX3G1PvOoPN30Ip0R9SPMIMYCUrmP2f+z
	 L40YH0tYG56m8bR4+hdOSsDcDVCOF32YrAzkYLaE=
X-QQ-mid: esmtpsz11t1796633541tc656c106
X-QQ-Originating-IP: VzWpNd/URW7j1r+18lJb/2aEH+olrOhaJIBoaGCAH6A=
Received: from PECI3347 ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 07 Dec 2026 16:51:39 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 1491536306664406038
EX-QQ-RecipientCnt: 7
From: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
To: Alex Shi <alexs@kernel.org>,
	Yanteng Si <si.yanteng@linux.dev>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Dongliang Mu <dzm91@hust.edu.cn>,
	linux-doc@vger.kernel.org,
	linux-mm@kvack.org,
	zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
Subject: [PATCH] Docs/translations/zh_CN/mm: fix CONFIG_SPARSEM_EXTREME typo
Date: Mon,  7 Dec 2026 16:51:06 +0800
Message-ID: <348AF72591419D23+20261207085137.917042-1-zhaozhengzhuo@uniontech.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: Mf+wQkWJ2TuY/InCumzVqN/6j1JPq23dXUlQu8HQAObRbWGrZHE7wdjZ
	k+Me3mFM2O0xIkk4we8nDuvjmcWXXot1h5awSDgNND4Oh1aeBiilqjZiUY/AHtBSFbRqLDz
	AinzQuO3i7jJEnRwis1QGLRJHPuFUNLRf/4S2Bp8Dqr5oENuxLgVITZsMS3zx3cBrLPND7U
	9UeXDqe7DqWr2oKidBJgDymLQbg5GduUe0ur37JApYo5vW0W6+EZFA2lgEYlnYJWayQPoM2
	RSHwceDdr594GbDLJ4AHV1T2qo7SlYub0c8zy3i1AvFOU5dtR+aDZKVJ4u232qQJnJG2Qxb
	O6N8yxSMuoEsIg0Ye0u4dGeOctN0B1cuy7XnTBU19Y+t5t5Ey4CUqd1e8mtX4yYaFZrnwJV
	VJcmYZsG5BLIG3lOv8pmOG6pyspsteQd5dpTE0QjbAv+LUXWhpO8Jl72szRRyLjKNKbE4y/
	VzvHnhPZHLLQH2+SZ4iONKG2o8jI/C3keZn4h4UxIZiGg1YIVAig0MLAoHi6imML/UN/Jj/
	Ia9jhtbkCP0Lwycm933VWeymtlBrBgYUEDmOGp8uaTszTrbAvdTtX3YTcBQG1vLU7L8mm1F
	+sZSiDc4BPCZxGZgjfLx6Ru2CP7yssD324g88mP6+TCH5BHJAeTj16apQjV1pRZQu9zzspU
	thcgkde0kTj08Ayn05sLjpdw79x0NXtlPsR1/7LucXbwWF1dVHVlk5ZCEtu2ocb4fERORaW
	hVE2nXk867l1aSrn3hqgI9m7/69MWcnYA6/apFv6mEAdKHS2+bI9y2idGBPWL/kNt6qB9z+
	iYBql5PU3apUcN6tubO+dR+WrSEzRRR530ki1jOOz75oOzKN+zkgueZL3xsvtP9+FuDgeqc
	9dxEIWLYvy6k/lYapu0OBlZTCnLXrfCRzmRm3TwCKg2hf+3d/bDJ8j7SAsaOtNzpU1hrN9X
	RW/BxWLPuN6R9hd3r+vyLcBpby41aQZlvocv+I8fGOodV1e7vKzuxmxjOPqxsL/u8AErYve
	miochZ7PB/ZLPFqVJpt3Jj164ukXJLRaRMHv388jmOLfVnzDgHK4qQrnfYdkg=
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-RECHKSPAM: 0
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: B51EE140004
X-Rspam-User:
X-Stat-Signature: 76qyzmnsksdcxbp94pk3yfy3uqk3gpnw
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796633571-48636
X-HE-Meta: U2FsdGVkX1+/vteYX4KVPlUgb+mC0xjNw8zZgNy63B7UV8ncOmTA+2j6BNGJVKCN7/NjMJe4tWo0gPNS2IovNYvTE2/TqZDAfDI+AoDWL5izEqqttP1hhlwVIJiwkHgQZMGrUkCDUSx9dIo76xk5vVVh+kQDa+2MbfwICX2hegAQ8O0g8Iy4RxibfnemAZgZr+Ej9r9Q6iwk6fAIDpZmhQGYQ7rXB66zhczs9suwSpDQWjm6nzjMiGpwJB7YccpQXwyM9CSl2d4rjerdZa6jostG4Z77hKMhMMnP+U7qjvVj++TGjj2Oie/6Rzhh8wsAcJlLwLgtCxOLyMkaM1TlUi4wuKiKHpoPU3xOfuX2XR/12FrWQgfYY3GOJYGjBLeS4H0LybxxRzKtBq35TzQzgX8wJL2zr9KlSl5pEXMkHlan369/qVp1ahEKLWdBkDyOWLvFPAwA73nGHX44rvKpJabzug+2AtXcUFDusL2ctzEqoorN8Bl+OFLLTr6xaXqJ/QHcMYhHF+xd5wDBJ0yA7ykRtgL0qFfK8BTPthnoABqtXtGOCaDJ77S5vB9tndSF4UUdbJGQ5Lg8T3bTqaVVpx4j7R6VMUe+mW2Ruafj7ZzYdsRgKqYQNuZT902x78Rpv4S4dpPcZ7RRKGeuKUXHcjQv/C0T179WeRp30fVqYaVjMJZON7M7EeNhDMxFSIu4HwTCwVDm/ifCcXDldCev1rtkKKQ6mYscP1wKPP34rAkHJ073EvUswNaTlbKoOQVlvANLyM+AVZDHwQSFRyoioKOXr17pDdmkKQcgP3vFQltZWMSZKr5oCVR6LiF/szJSIiWK8+cRLOvBA6oMqaH8P3RJ9KFuibNfHpPqNLkTTW8V3UlykKXf5+yRqLjSmeB1PLm4Gd39K0BADb/hs8AOcZh36uC3Q3pKfHOoMejZg4CPX5jlbJ/NtkOXNjp5Y9ELhevZ6hs4G2q3yXIoazR
 zacgBZ3s
 CPE901fh/3ppGG5kxa5thGrb+VczZI/J+ul8MSnLtMLycj855nn9djHzajoKvImWYVzapfemAJQAfC72f+nPqRGKjcBAllDLzmqBvktiP/B4Oj2chENliHdoWsL0YQGVabQSN34KY6Ga/NWt62EUXaM/+qSYMoBXVN+ErI/irOMxSQQC9G8HHV1uthdRYVYeEpRdIdYRBJZOh4lf5TXEuowfX8Bar5b1ZXOkLoWEABiWsSVipg+G+iw/78oB1G6Hf+kYIPFNi49AUBhvDg5y0FMSe2BWUoPnmFkZNE9IypI1cIcJ8ZKOeeyv76Orw0V5pTmaIiaWI89ly/AOgOPLnssoi4UgEjQ63qG/uDjnLVOClweM1fk832O8o8bScmujlhYBpeCwvSQ/hpD0lmgTSbnXDuzHVbgFKPcVfRpaZEtVZq8FoOlV3UR1H0+GEkQs+NSmzmBZjFVdidJWCk8AHDZoTM6l5QszShS5VUS73ek22y4cB+KNmVF2XPNPyZgEfuhBpXIM6DTWCV5/MLDl/3YrFYQUWbNlGL2f8JqHZvSdP0NGO31JcYiOM98mO3J+D106FwZEATh/kC/mZKIbOPTqcJWfe89FILB5qDQaaqDvC2MtWA/aynNBt+W1fte6NzJFMwIZgmZ7Tfdz6g7sGx4kONA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The config symbol is CONFIG_SPARSEMEM_EXTREME.  The translation is
missing "EM" from "SPARSEMEM", so it refers to a nonexistent symbol,
while the same paragraph already uses the correct spelling below.

Signed-off-by: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
---
 Documentation/translations/zh_CN/mm/memory-model.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/translations/zh_CN/mm/memory-model.rst b/Documentation/translations/zh_CN/mm/memory-model.rst
index c0c5d8ecd880..2f3627bc3dca 100644
--- a/Documentation/translations/zh_CN/mm/memory-model.rst
+++ b/Documentation/translations/zh_CN/mm/memory-model.rst
@@ -75,7 +75,7 @@ SPARSEMEM模型将物理内存显示为一个部分的集合。一个区段用me
    NR\_MEM\_SECTIONS = 2 ^ {(MAX\_PHYSMEM\_BITS - SECTION\_SIZE\_BITS)}
 
 `mem_section` 对象被安排在一个叫做 `mem_sections` 的二维数组中。这个数组的
-大小和位置取决于 `CONFIG_SPARSEM_EXTREME` 和可能的最大段数:
+大小和位置取决于 `CONFIG_SPARSEMEM_EXTREME` 和可能的最大段数:
 
 * 当 `CONFIG_SPARSEMEM_EXTREME` 被禁用时， `mem_sections` 数组是静态的，有
   `NR_MEM_SECTIONS` 行。每一行持有一个 `mem_section` 对象。
-- 
2.50.1


