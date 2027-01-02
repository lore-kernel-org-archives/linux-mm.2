Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0679C606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 11:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NP+LHKrP
Received: by kanga.kvack.org (Postfix)
	id CD5456B05B1; Sat,  2 Jan 2027 06:37:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C133A6B05B3; Sat,  2 Jan 2027 06:37:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A8B906B05B2; Sat,  2 Jan 2027 06:37:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 63DFD6B05B3
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 06:37:04 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 341671C3D3A
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 11:37:02 +0000 (UTC)
X-FDA: 85611334284.12.486F546
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id 18933140005
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 11:36:59 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NP+LHKrP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of devnull+topalemirfaruk1.gmail.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+topalemirfaruk1.gmail.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798889820;
	b=dmIQPF1ePT2j1ZdsHQxraIwo2TlLBBOmB+WQKH1aHKmQYDSamKsJ2sZ+4dyRf9tZbomBYn
	KTbWAlKX02O6xrCB4gzQe7+1zBCTMF0E4kszCXUoDT1iciwmktTe1q413Y3bc2ex9RCcGb
	hU6x/1SqJjoIzlBn0l8qZpruOVj7FkY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798889820;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=S/Z4OIBftwBJcNixEr3u36b7SA1tE0nfe3l60INkYe8=;
	b=xKCCW/kWtQjgOcG9qkxGm0F+H3v0nmbpfOCW7UTrYh61JhGeK2NAjz9PZfXZYRPFfR8zPx
	WLaNFOO0X9XIKveI2uzf9fVF+xQOlS5/mrOdqf5UfDze8TDuxuH7BjLbE7EYSBZGOGhsiK
	Us6tlX0JfWCraza9KcmT/pAFQBG3yRc=
ARC-Authentication-Results: i=2;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NP+LHKrP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of devnull+topalemirfaruk1.gmail.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+topalemirfaruk1.gmail.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A0AD460F68;
	Sat,  2 Jan 2027 11:36:59 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798889819;
	b=qPT1abzpw/NI91qRU5KxXHhQAitsVTREsOsc1cUBINZz6tArRtEEG7gXMoBHuMvHZ4k0
	 rv5q2FWXXjFksHMaB05Mqwy7SNNNcdiOuOpQOs/KNAxR3VzWft4WS9iFhON5HHI/Yz92X
	 EiH5Me4J8CRy4dJAl+eSYzNBjp/RdWKcoMYynNQjW2byNfprvSJsgAil483jvi26d9N1U
	 Fy6XRR2Mu+sutBCukCm1DcLjVREtZf9+QrPFY9mGVZwJLYoIHurwa2pZFqG7myeZ1SXre
	 wsFyKml+6QbAJdei2Rs41XEeBnyrJvydnWjZjVZackbUfuzWdeOcI1aWgf0SCJl4Zvw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798889819;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S/Z4OIBftwBJcNixEr3u36b7SA1tE0nfe3l60INkYe8=;
	b=d0+V1UcEJFdVjQVaTJ5BxyMlioPdt8UJYZFgzdubrvTfpOrIwxlMbugGUVxd+GU10AOf
	 S0JlrSnlRheGfFZB4go42quVnFb1lMoqMOwYG0NoguoPjSzTaZrM8klKC3CWkCBq3BuK/
	 C/ZCNoII2ZcL5OpzNMw/d3TJtQPaWJNW5QiAuT4rXnGIM2xRK0wdPy/LQH1/8Clyjpeps
	 0qEt7PFToTFqcw2s+zWfynN/7wSae/wUZXmZdJ9jj+1NO+0UNhyxTXU6EIBFa3H5EaCnx
	 9W9ct1UTAv4K65uCsv/A+Q6B0I6EMe+yO1vFjzJq54j6oNRcWlS9fRHPiq16udQ5HVg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DE0161F000CA;
	Sat,  2 Jan 2027 11:36:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798889819;
	bh=S/Z4OIBftwBJcNixEr3u36b7SA1tE0nfe3l60INkYe8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NP+LHKrPE+7+bkiJs3tRLqGbfHuXmIyKLPai1V2h8OBgLC4YzfOzedUKDcX7K8Uai
	 H+HZaNWE+7hNm743bLcm2zE2vGnZQByQKCxlPx/jwfHCdHaKalqekcGkut6Odexktb
	 7YDTxIdHDLvw+zVV99lTm6X6tecegeeQ63BqQpBqTXqnnWn8573Co7t4JGhgymKSxY
	 6wYnHx8wIVMyjWy/4rJ31v9RFcsSUP7l5r/NLORcwZk3LwHC2S7I2O4HLVm4MDEZTu
	 FmOhLz6K1WWTQZPs3i2CjG2OONNkcZHTo1/863VW6ktu/dqbROGfSkrC1HRpqlNz/u
	 I+OZ8BgNhmz/Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 649B65954E;
	Sat,  2 Jan 2027 11:36:58 +0000 (UTC)
From: Emir Faruk Topal via B4 Relay <devnull+topalemirfaruk1.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 14:36:57 +0300
Subject: [PATCH RESEND 1/4] tools/mm/page_owner_sort: NUL-terminate record
 text before remove_pattern()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-b4-page-owner-sort-fixes-v1-1-ba4f7c687623@gmail.com>
References: <20270102-b4-page-owner-sort-fixes-v1-0-ba4f7c687623@gmail.com>
In-Reply-To: <20270102-b4-page-owner-sort-fixes-v1-0-ba4f7c687623@gmail.com>
To: vbabka@kernel.org, hannes@cmpxchg.org, akpm@linux-foundation.org, 
 david@kernel.org
Cc: surenb@google.com, mhocko@suse.com, brendan.jackman@linux.dev, 
 ziy@nvidia.com, liam@infradead.org, rppt@kernel.org, aquini@redhat.com, 
 audra@redhat.com, caoyixuan2019@email.szu.edu.cn, linux-mm@kvack.org, 
 Emir Faruk Topal <topalemirfaruk1@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798889817; l=1652;
 i=topalemirfaruk1@gmail.com; s=20270102; h=from:subject:message-id;
 bh=aqvjLZ6L23jDRmM43xX/GBl4FOOoHqNG8Cp9iqf+pBk=;
 b=xM547rZWsxtNPTjwEb8MrC9fW+wLnnxIXa1WT+ibOtwt/gk4R+N5lHravp+fn9izt/I6eGkwZ
 VYG/cCdr8+EBsGcUAeW3nMgCoYwHZViQ7BBXeAa1szdFDF5DYWc1Qpi
X-Developer-Key: i=topalemirfaruk1@gmail.com; a=ed25519;
 pk=sJyGqxY2+7IhwfepHMbk+wkQRiIqWUk3jbsPfB4XWlc=
X-Endpoint-Received: by B4 Relay for topalemirfaruk1@gmail.com/20270102
 with auth_id=2091
X-Original-From: Emir Faruk Topal <topalemirfaruk1@gmail.com>
Reply-To: topalemirfaruk1@gmail.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 18933140005
X-Stat-Signature: i8axh7tcycd4m8t7an6msyxdo348r3ma
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798889819-351535
X-HE-Meta: U2FsdGVkX1/uEyjE8hlqeCJMrCA6VOz/ugg5aXHerRO8EUXr146ExyIH5FDtL+f+5zSVQvRl8/rxrrRXBuZWbeDbghkby78CWp0Tc+XMEVrbnMd7ApEhqC3VBPMNU7wmsX7aoa1RaYnI14cZvY8eQswCqa1acvjptdsmF/9BG7qnhFIgPjua7d1CgkFW2wCNQ/mxLUYXP5iFU3IgSUbj6UPN5Mb0j44Q26aO2QbUqqwF2CoUMBy5Zp/6RPM5mqXqMDTnk1gOGtmaICSv+MMJFUH8Hh4qjVqb+UWTL71kZpRi7AglmucLSKcbHKtLkL+zqg4U9ypA05cX/vB1tmQOL4U2MWtQoIizqQMSOE4b9Co0EUqXuoEt0KcIvID393FLxdsujaAT37mvrvViRzSRItkqmhLNpkXZnWTfiCTfuqOHBWsFKirWR48d29U6GJclSaDoGq3Sb1KJYJPCvKJSXLJMfu3/2Gv1zmGsSOLpXZUDxH0i3YurqO4IL1C8h9BtwgTOOr/DI9J9/fv1yFBdjYUkCF10QBQyWG936pMdWPTKF0WYuyHezCruw++9lfg+wVqOpNXVtcRbfq2354FsSwCbyDVBJHhskDu0Wtw250p0ba6Vht/0NGIENNkAzQvQVJtHjqKfkD0LTveB2Nltigm2/EpCJjSLA00qSL0opOjvSXZuwbtdPjT8V9Bcl1N5WzERF7cz7XSG4IBR/9I0/IQLKHcl1FvWyl8tDUMkf4XIq9T8nRHomMeLWKBw4nQh+OZIhzXt4NnpCN3ZPmBs1IG8Jr27WgIj18sz+f8bhm/ndDh+6pMHX2XDuQC/FzJdlHwy8aPHO567Of+uVUITo5k7RfxlH5mQwByJYUAcAz1KGB0BzPTfFbr1IL9b8r2/M1Z6otOkcKcewV0NZyYxsgdnX9ILMaWNnsV1QSS/JC0Cb69oR7X21v8NMfrd/eO3AWwZPNC+J25qw9AkK/3
 5NGQ6Vsx
 RfEJzoTQCWgfPD15/+oD7dJqJz6n6CsW3BXduYqPsk5cyOCkEJduGRjz/xu4nR6dYtjFsoMkfUdgIsxj5S6tJETZ9ydSB/kzWJuyE6hogFz5frq0xFzMz1EymzKHpHKd/Ego8sT+/QF5xevHZJG7QhBNeC0oMd+X2BATQaA4KswCyosQIAs9jp5Y/etwu/2VuZyHhvkKXRfsmMmRq2S8ZWhtsPl9Hx4lsW+Hi6Hh1WxX7YhWxV9dkhiDpPjiCwfcDCjNyqMa2C1WXhfiKHCF/x7ynIcaiOtAFK77KSXb6sY4VseiMXmBnCNF0/6uyQH5tl6eqYoKI4lzdbEqEgJAy9dgHWJJK6iC1BRqZXyuLbKvObj439hHMdtsqEPvBZvNJ9Nede7ran7Ydzz6FRJ7SoZGEUzUo9/p4XWImVlONpimS3+fVGArWoIl8s/8nrNP4mrWRNbGRzBnDuv98oabtY+eX75vDnp5g8NNL+ctKy5XgB4GxLUAkuhR2rmwHrp2vds3xoj1jgb3uPMP9C9P+bazXgnpgO+CyYk7wxj4incdR+n8YqX2JMSt94D393rthcRz46tZUAFud4CfJyDoxbIBYSfhmJjd9vHNeo4eQAxdCKt0yDKIIrvnCISFl+UTvHA2KuWEV+TCIJalMCFnsjT8utdsLbzmavCB1rwFfHOBK+YPuBKoE0GB83c6Ej2RXYP699Qd1sw7uYQKZF54mLR4WHZZqqmBxzzczL2bvl9jc06QHNNUraTbvsJG8XKvsHtQ/oYfe3xMcaWMoTChDiRCAFZh1DawBnbP5x2DMHBhy38lIg3RWC/kazUW8+1TYreUlKeXGzLWFZaxO2N0GeMOwevjOSYNZafaqsEjVh2OxRPUC8SrmOzwdN1mFyoo9PDN+gqSmgLBOQF9Ixj4G6v8SMk8YbfquWLax4+w5KjD5KVlldujo6khC53rEm8tlOi7ekXD3mlFT+H91765vuPpM7qN6
 XpnBjnsR
 68a7viqmY+UCGWqTHf8R+L9GqmmOjPZ6iiqvEqLEh6nur8t2NhjjopXNkHzukAdlZuboc96P0Wh1yVuLjxeAAXLOFkKSk7ppFCfGZ6xv50k=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Emir Faruk Topal <topalemirfaruk1@gmail.com>

add_list() copies each page_owner record into list[list_size].txt with
memcpy(), but only writes the terminating NUL after the optional call to
remove_pattern().  remove_pattern() passes that buffer to regexec(),
which expects a NUL-terminated string and therefore reads past the end
of the allocation.

This happens on ordinary page_owner input whenever the sort is not by
allocation time, because the timestamp is stripped in that case.  With
AddressSanitizer, a normal record fails like this:

  ERROR: AddressSanitizer: heap-buffer-overflow
  READ of size 248
      #0 in regexec
      #1 in remove_pattern tools/mm/page_owner_sort.c:251
      #2 in add_list tools/mm/page_owner_sort.c:597

  0x... is located 0 bytes after 247-byte region

The allocation is already len + 1 bytes, so terminate the copy before
calling remove_pattern().  The later assignment of the terminator is
kept, because remove_pattern() may shorten the record.

Fixes: 63a150623a2b ("tools/mm: filter out timestamps for correct collation")
Signed-off-by: Emir Faruk Topal <topalemirfaruk1@gmail.com>
---
 tools/mm/page_owner_sort.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/mm/page_owner_sort.c b/tools/mm/page_owner_sort.c
index 89e59bcba2..ff64315d03 100644
--- a/tools/mm/page_owner_sort.c
+++ b/tools/mm/page_owner_sort.c
@@ -593,6 +593,7 @@ static bool add_list(char *buf, int len, char *ext_buf)
 		return false;
 	}
 	memcpy(list[list_size].txt, buf, len);
+	list[list_size].txt[len] = 0;
 	if (sc.cmps[0] != compare_ts) {
 		len = remove_pattern(&ts_nsec_pattern, list[list_size].txt, len);
 	}

-- 
2.47.3



