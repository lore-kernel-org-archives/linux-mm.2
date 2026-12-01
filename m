Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0F9C6606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:30:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oOer82Xz
Received: by kanga.kvack.org (Postfix)
	id 8EEC16B05B1; Tue,  1 Dec 2026 04:30:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 89ECB6B05B2; Tue,  1 Dec 2026 04:30:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 78CCE6B05B3; Tue,  1 Dec 2026 04:30:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 5746A6B05B1
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:30:24 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id DF4DBC0E1C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:30:23 +0000 (UTC)
X-FDA: 85494893526.04.2CA9AA0
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	by imf09.hostedemail.com (Postfix) with ESMTP id 3F9CE140003
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:30:22 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=oOer82Xz;
	spf=pass (imf09.hostedemail.com: domain of artem122novak@gmail.com designates 209.85.216.48 as permitted sender) smtp.mailfrom=artem122novak@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796117422;
	b=3u4TsB0KcvfImFk6WlN5IxTu1t9VgiI8FIbAxNUdYQqS36fCPIoGQoBIn2wnPfDhZujThw
	R7bSlhz72A01Cb1A6SZzQLKRGoEfVW5TxwFBkCf4bDWNGKR1mzWASvSmhGTqRic/FAQWtY
	ewomxiPeOcuSPVx+M1RFixDr8kW5q2Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796117422;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=EB6G6E0D0X4DHNwq7STpQGigeG3nTvS2LeG0iUJXRMA=;
	b=O+iERHTzeXDwsUdwXKSsjIZYFwF3zH5tCbsnpp8hS2eUnbcK1QKV60JYQpW8LtI3BsPbH1
	ZRqt5x0w+ljv9xdK1k9MEIMLqzaJVv8ID9gpQ44fOVopMRp4U6WxZemZHJMuC8h1OlKE4n
	Pj8JxQ2Y4gyyDbGSRemXAANmExDMxso=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=oOer82Xz;
	spf=pass (imf09.hostedemail.com: domain of artem122novak@gmail.com designates 209.85.216.48 as permitted sender) smtp.mailfrom=artem122novak@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso6090387a91.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 01:30:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796117421; x=1796722221; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EB6G6E0D0X4DHNwq7STpQGigeG3nTvS2LeG0iUJXRMA=;
        b=oOer82XzNdgO0a/2va0ZaqYC41XRHdBzlmC8gW5COswwzxvL82WTvCS0js8/SClpeE
         w1sSkuwXZdwn/LEGSeMmqF15dVcvN1NQ9vQkNAK4vk8qo6KCWNoS5VfZwutJOhZJYOwU
         SsHckulFnwzwrMuUaYBuO3EPeDUCKL5zpHwLJ7IXBkybP8+utnps6Fga0H89I6yY3PLb
         ijemHSE+KmZ1ewmEPDhW4XeoUnfz+30LsgcaK5LZBBFW/+XXez4O9RPkXLI4XS2CLx3J
         n4mkyxJ0mpAjaEsn4g5QxcUa60hwN/HmIWb5oMt1rVPV4q2db0RtUuIi1FZiXK3/B/iu
         FAmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117421; x=1796722221;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EB6G6E0D0X4DHNwq7STpQGigeG3nTvS2LeG0iUJXRMA=;
        b=0/hmpJhTW4gwSJ1XpJINRkUlpVoKz5RLMEhYmEz2W1RKErVECFUJEl+iY0Ic5OMGwt
         anHLYomwIr6bXQ05jycxPHQxe3aZzxAJ5OnNNBVruwrxvqJCgXUnpjmgy3/pJ167T6fG
         lbhZNgz6xrmEgBjoORL7T4ySvAi9PhlL7zTrAKqGP8L8S9PWm2GZa0pGwRjFEP339mr/
         dSzdxqMz1ng0asT87vfFzGyutix1GCabIHOfkH4+I9T0qY7dnBREz3cTWALwAY6M2ZUy
         RnPe7vSsJFkL1qvVqSWQaHf9YqWawsqEIB6/gmM8uld399deLaQQb5YbBMDyDYM+XcXt
         O10A==
X-Gm-Message-State: APuU4Z8Bm35cbV912a29H+ayXTGNsKydCX51E4BDMc5u7nH34xyvLAS/
	2yYAcWuyeRdMFC27+Ahu16XT5C6gJd0Azg83P547J9ufDmCB9Txv8VX6
X-Gm-Gg: AZFdTZdmUi/j2zXJVDcH80CmjK0hYSzLI1zKq9FN402Z3Zv5BCT2jPH9rDpmxtXXcbs
	URQXOn+qEon+yoaGpwcbQQU7GJnjOHMmkI0USHaBz9Xb33wg4et3XHVrAbteSVve460eWFJkoAA
	HbkxDpfbdZzas4YqckElXeKqebIfz/yaSR61M7ogZdO2tFw9A6ca8FU5ymlvDy/SerCF2dfk2Tt
	w4mmJkhPLbr+EUm0a1mlfCIS1e0/ca5JEn9QkW4LJK7D/1DdDWZ9RrBeyNNioJQQxiyPriSp4z/
	7hMDtymYc6s3M2/PNZVWA4jzZ4Onls5/lFwKwyNG/BCLCn+Cijw6B/JN8+8ue2MiLYhEJuYTlVv
	Fl50ePvUWkH24aF2GWkYn055FczpPno9FhoOcPiczsFyYIOP/bp+6eghCTiPFkqKOQM4L6I+sru
	xDfeoC7WvchsW/MhVCgb7O+2yLiiYgpD8d76n43uUsxzak3NxcwdCDBtOmL/oihnCDwBQQlqsLz
	R4x1EGfMAZLm+KWusDUY1lNqQ+zs0ol0W8P2ODK5cekdtC5XuXpgz18t+zAC+mDeRCZM3Ga8WRZ
	zNSxkX0AdQNeV7hBY0KQXZtA5suR4iOhuG2/vViXJQukhgvfAA==
X-Received: by 2002:a17:90b:1641:b0:3b4:fcba:8c57 with SMTP id 98e67ed59e1d1-3b4fcba964fmr19965915a91.20.1796117420886;
        Tue, 01 Dec 2026 01:30:20 -0800 (PST)
Received: from fedora.tailc1fb0a.ts.net ([172.219.65.15])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0b2c4sm56845569a91.4.2026.12.01.01.30.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:30:20 -0800 (PST)
From: Artem Novak <artem122novak@gmail.com>
To: rppt@kernel.org
Cc: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Artem Novak <artem122novak@gmail.com>
Subject: [PATCH] memblock: add missing newline to mutex.h
Date: Tue,  1 Dec 2026 03:30:16 -0600
Message-ID: <20261201093016.29746-1-artem122novak@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 3F9CE140003
X-Rspam-User:
X-Stat-Signature: hyourxd9enoj9rigcqtjsy344ha7455p
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796117422-697840
X-HE-Meta: U2FsdGVkX19lXgHO0XkBUf9fwp3K/uzE2y1B4cGsGeDfnR1/J4gyrtWEoLyjANlY/ZDpbW7BavQ/6wMmwyDib3BLX1pCbIzZ8RKq1k/fcRYy6tX6NgvT28Sqbq6fiScuy9EbOnSn9N2VbB3T+mWsmzXmeZ+zobY30/WvBP8amzDOCDzAbPLoB3ctkjTQXWV0dXUeKF5EBh760qbAMgaPoAj3S1HnRsn7qHB/kOm5zX8eIO2yHCwuDadJpzRSmNMxjp1zl2RtkYQcIoGpjMYd5bSqZ/8lXlGhXEHhvPOS5B6e84SsPu5I8qg4IHPYR1hDeWy2SDtBmPlpTIe0ia6ycv+l8bLIE7QkTHvZ2jLB97cCv23e1ygbnOi2JR8crI7Dk8+rOsPxR9crLCUDPsOXqypygZ9kc/r8p6h0gXxMzttcP4N9XuXqJqp0ozYCz1FGIEi10G0Z/vIC5o4pZRg9FfckD1l0+tDEhmHgTJTg9slloNzN8LMzRp8kNgifqkIitoqYs8923C6wtjWgUcIX7p1Xw2kUcwXXMI4Tpo9/tjbJ8/A1QZxvs2W6i88NrpJDbWYgOzDcPF9ewFdFoOAgjghNSzuZhUMgtn6jPHdlnemXoPtnttm2oLC0s5h1CPhSo30aFGbEuUta1fdP8ay499NBbU49czR+XWOWP9T5sUwqwXrIVp58WTMQBCfD87RiT3GzHMF9OhgVo9vUW1udgIvWDuW9w+vRYXTT52EFtF24geKo4ogyp/kGl1Fi66X/kJY+afYeoV3JI2Czm8qIycaBDHO0jZ6S3lwY/B0C96dsMQePuQVZV+BpkfFOY9C0FdJzB+ERejjcZFQcVEaCulEUiSODGsWpA3XcPQpoMPJI8t1q/PqLts3XqsJ1qiw7cYNXXc5YMwOecbdX0vkqYfIbB+Qw9F1+jwM403AKu+bTyd+yUKzfHcXKrGUhTHM/sx/O/Uzxhg5XMWLUuu3
 7+8l56OV
 wicnWUUDrUBuFJSBgwrgFdhjX2XNCexhTESm1DTzC2S2o2UftsrGKrCAdonOD8EC0NyWMg6OHbBE0uDjn3ePd4GcNDCk8YA9IlXso7MYP0bFuY1AWfh6qIsT/uOCvoZhg5iQGwvbDnm+1cGrJbgcwF0NM0nK8bK83feBnpXpMblxEG+q3oPCLo0xFHP2/0reoez1+4y9pMaKKGOQ1fnLUE6CSSHgGbG0LAVP7t7wsyn9HJKeDtkpx8TlZEbYi/zcJvs13A/keWMK1jkGeoYIHEbMkSThF+IWQrFM4GfYXIOti52vrBm/+hiomlj/B0UJeOTPrBKGIwvcssUzojxyEC3Kv37k/nSFOi0oI9NOKqoGLmfoBW5/OzX+yNl/3qwyKaZCuwA2NYU7MmkRu/MwKYzsrDp3zuwtMV5cjojxFrT4o9+wlCWwSys7864Mw3OYXzLT5BKxZstwSQ6SDFwKWdH0SrT+nnsY6MvsvWekp1O4PirCcSVpPhdZ+ZZeJAEs1obKUuMYcRRNSiYE9kdvCaePEFA4AyYkXuCxfmUUZRK2DJs3S4RZyxsKXfDOvrQKnUIjdpKlTkLNQ5nEsCDTsTqDRxSl+5xGnaXz+qeOuakDdFX3G5ib2cUtkYOxWLex9tdP3
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ensure the memblock test mutex compatibility header ends with a
newline.

Signed-off-by: Artem Novak <artem122novak@gmail.com>
---
 tools/testing/memblock/linux/mutex.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/memblock/linux/mutex.h b/tools/testing/memblock/linux/mutex.h
index ae3f497165d6..17ca8a985df4 100644
--- a/tools/testing/memblock/linux/mutex.h
+++ b/tools/testing/memblock/linux/mutex.h
@@ -11,4 +11,4 @@ static inline void dummy_mutex_guard(int *name)
 #define guard(mutex)	\
 	dummy_##mutex##_guard
 
-#endif /* _MUTEX_H */
\ No newline at end of file
+#endif /* _MUTEX_H */
-- 
2.56.1


