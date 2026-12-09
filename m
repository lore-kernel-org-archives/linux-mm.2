Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9FBFB606A33F
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VgxQl3gw
Received: by kanga.kvack.org (Postfix)
	id BB53E6B05B2; Wed,  9 Dec 2026 04:59:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B65556B05B3; Wed,  9 Dec 2026 04:59:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AA26A6B05B5; Wed,  9 Dec 2026 04:59:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 8D2FB6B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:59:14 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id EFEE012032C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:59:12 +0000 (UTC)
X-FDA: 85523996544.15.A86EBE3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	by imf04.hostedemail.com (Postfix) with ESMTP id 0F24040004
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:59:09 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=VgxQl3gw;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf04.hostedemail.com: domain of liujinlong176@163.com designates 117.135.210.5 as permitted sender) smtp.mailfrom=liujinlong176@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796810351;
	b=Uh2hmIZc2TTvQHR2Di9MWpzrVBJdbxpts6pyaEuyRZlGB+C47zuy0YrtrZHyWGIAntxveh
	qSPEvQlB6QQMeVRtf4J4ywouNAeKoMDbNQAKkQAhUIpQ3YofCzQxm7PLbJir/lEGUoIdd6
	dcWVrlySGvbo8TOLGrpU0Drm2kVxMmw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796810351;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+DyCdMGmbkVtX8Iq5wiC8WOLrbTBKm6SvhRL6V8hZfI=;
	b=SaMg/bLrV1sj+GVnhE7JmUiDoJafHg+pZSJY03qrcNUKK3k9VU2NkLLKrojgp6Aqgl9hBw
	CorR2XKRcAYMIJyQN8rgzCSwa5+Jy6PCD+d3TpiC9g3ASayEBPV4p3nDwrXfGeGw3b891v
	1WEr2BYOdBoRbYsBKdSMKfhQ5e/n7Ys=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=VgxQl3gw;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf04.hostedemail.com: domain of liujinlong176@163.com designates 117.135.210.5 as permitted sender) smtp.mailfrom=liujinlong176@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=+D
	yCdMGmbkVtX8Iq5wiC8WOLrbTBKm6SvhRL6V8hZfI=; b=VgxQl3gw50o0e4fddX
	94SfdaltblGR08XiDQqYEvA7ffjVS0uktry7M1Z0J6oZE8W5qbJMqc1Jj0/Zht+V
	NMNdPjL0QW5ygJEJDebzh2+L6g+9yYxXnrYsC7mbh+nBNcDtMvrApjReuqtkCaI4
	xkaGCRN4hS/P0kPTyliedSEIc=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3l39UJhlrfvnINg--.5519S2;
	Wed, 09 Dec 2026 17:58:45 +0800 (CST)
From: liujinlong176@163.com
To: aliceryhl@google.com
Cc: liam@infradead.org,
	linux-mm@kvack.org,
	rust-for-linux@vger.kernel.org,
	liujinlong <liujinlong176@163.com>
Subject: Re: [PATCH v3 1/2] rust: mm: add VmaRef range query helpers
Date: Wed,  9 Dec 2026 17:58:44 +0800
Message-Id: <20261209095844.881316-1-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261209070216.395567-1-aliceryhl@google.com>
References: <20261209070216.395567-1-aliceryhl@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3l39UJhlrfvnINg--.5519S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjTREv3jUUUUU
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5xW-0msZJlW8SQAA3r
X-Stat-Signature: ereic9js7toqt6qerw9sz91ba3crqmfw
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 0F24040004
X-HE-Tag: 1796810349-214337
X-HE-Meta: U2FsdGVkX1+z47DW+RHuhbyDuk1wa7OjAPiSzOsTOVoxAk9/s4ZWV7M89RSfR7M4UH7qyhqkv/QK7mDhnPZFySPZ4K2Qr3JZ7+q9TGflvsEkQmFhaZCdQwUiWELL72ZoLLl+6mrRCvdu9QNPug4Fo/0xZLqRwlavaGTAIsC3eoRXcjl1+6wd0RezPYc6n/vrsGJ3eKsRp+7c1+MD8fHKhputWRpmzLT0fYM+sXhQGvhBivprxnJAoth7rh04PsmbIZhyluOSKL/D1rQLDlX3zBO4mvsZBnvGKseYlDmOLYA7LiZnGYygc0BU4irvL+Spub3veDtMfSypDB0mExgW+nErrRBETTJSlhHj9/ZFqFqk4QrLaYwz6IFRcBG9LPyH1em6ohYCcTEFHHUp4K57KTgbmJ+1ID2GWL+jbcxWjovVw+7e7LCItAzwDYvBDd71f/A6mO3oujg56y+kbZhgiFWxXCH7na3j04m+1PbCgQ9C6qcbjBzm1O4viWi1lwvfkrx9l8uhktRZi6G5EvUNaJ5Qe3JeHUhsGTaF0IgDwAubdyaT9f+yZNHDLGnAlV49p7nr7DJTJPbhAoUz45WN/6WhbCFbdpJCWZBtBxoNyRhAZaZoGzpyRVQheAW3FwLeN9tVdy3NOjFrXp806E01qA+UU2fr7LLcKYCbtoL2tBb7mIpi8KGYQT13RrcnW6SdGGHOzVLlaznDCPG5wttfRQMBVOp2oh3ooLH+eVFOL3/Pu4BtbkgkgUr5/XORqyU4s+eI4JjxIKPwxzwp4ZYwsbSGAwecGHgB70ApN4Vgg4H+v7uPKsOx8qumkFP3Pf8eJ/wJ1qaAOpluBrrKMI3JsVvcBLJ6msy0HhBajLt63z6gbpZDlN3kZE4Vu6Zr6XO4bEU3DZWg7kokzn8hyAaZGkClgdjNplIvqVYEx2AwJY5RUUMvKgEhVwAstM/EylWLS6atWFvnfoygPY2sl0A
 tKvwg8WZ
 kFkxjd7sig8C276e/q2FqeZBGBviy904WjROWXv5i6++85YH2XubQciHIV2ORpzBJsU25LRmzOED+ZD8xBZNGGAQ2qgA1cMa3Kqxy/2/GAGjsw6/+AxYpAPzNWwwymFQAQoEBrT3RT7FzojbGcfpc7Orf5FlII6MrG7PFXJcDkvH7Q97YX9+3sNMcu5D34IQsI+aSDDEZ3j5encXSXG2nR+9+EJdJKUN/zg7DzYODxz0iwVqF8buKqoJLbvl3sdmIbBKtJ6wv02YLxRPjHE8EQZX2CSccEyMflAW5TE4ifNA14rsGOvwB+b3FwWYmmLZw86DCeveWnOnvI2EgyFekI2kmjahcz43NyS50rozTlkKmfxuLCw8dH7LZjVORMt3ixffeuJf7/ZR5S1NMTKtmehlI+gAF8EeIB2EC7fNmKAQcLDI/0sHgcl81QCuG1sOY/99O+TYEIRcuiLlz4p6F81ncqmOBborgOgkJ/ZkXCSQTjb1DryXYrewLkSei+ogG2IhA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: liujinlong <liujinlong176@163.com>

Understood, thank you for the detailed feedback. I'll drop this series.


