Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4B7DA606A682
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 20:11:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zgsq+Tni
Received: by kanga.kvack.org (Postfix)
	id 42A7C6B00EF; Tue, 22 Dec 2026 15:11:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 401756B05B0; Tue, 22 Dec 2026 15:11:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2F0686B05B1; Tue, 22 Dec 2026 15:11:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 07F4E6B00EF
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 15:11:52 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 17544A9541
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:11:51 +0000 (UTC)
X-FDA: 85572714822.09.1E10332
Received: from relay.hostedemail.com (unirelay08 [10.200.18.71])
	by imf13.hostedemail.com (Postfix) with ESMTP id B01C620013
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:11:48 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	arc=pass ("hostedemail.com:s=arc-20220608:i=2")
ARC-Seal: i=3; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797970308;
	b=lbyRAgJPK6mtx5wbjnO7L3eJUW0wLVjXPWtrDFLP2RU6/xYcPLhRTELlxcNeIxqIBcksKB
	ugaJ0X4T/Lo2yILjTz6w+A1gSh1BV7PjlYr7dzhPw1kM488V/SI0/1YtAhjbVeoJZZoHYl
	u9BWyjXruBWjyYVlzMC8AWoFzxlKYXA=
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797970308;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qr1AjT/W+QDdKZKgRFoS0a5F3uufhOXyU/d7jrcAWIs=;
	b=5aacZ12UYw1tCSW02hqHvXg0WjYnEelQrSJumntfhvn7HNm1dz5A5H+D1yCrUXubAOsHWK
	02EHLeFbsS0XcQqHjy3KCw11tkijXetxM8GPXvzcQUCReodR5SMxC/HDng/3akbY27cvDe
	Iv1FF1FGsejRDG46dUy9B1atbWq12ww=
ARC-Authentication-Results: i=3;
	imf13.hostedemail.com;
	arc=pass ("hostedemail.com:s=arc-20220608:i=2")
Received: from relay.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 58F4B140158
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:11:48 +0000 (UTC)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 257C0A0359
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:11:48 +0000 (UTC)
X-FDA: 85572714696.23.07713C0
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	by imf25.hostedemail.com (Postfix) with ESMTP id 28ACEA0005
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:11:45 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797970306;
	b=jmCLSdAuKB5qqLT2pRaItR7nF8E3ltkDrvAEqDK7NZs+MFXgJmRpOhkRkXn5qipmHtVY8h
	wXIIiJ2NLKBHq7pJtX203iLnJf4qPtzEhsbnPauGrXoQYjI8ilN2BnwbhvAJqVqLg8nUUI
	QBSNq/tMynP762bKvqOzFZdzsidZI1Q=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797970306;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qr1AjT/W+QDdKZKgRFoS0a5F3uufhOXyU/d7jrcAWIs=;
	b=WUT4MfU0X7+scFjAH59BArJbKMn97PFsCEESRXEP72DsQGiWqX3ghjf0VQxCTu0ePhUpMo
	s4mQCsIe8GqGn/KrLrUNZHiEDmSn0G63FpsIv3RlsPLRFu+sdKeThoKPcNjLq1hTYLW38E
	/4iDe1B36vl0a5rBHIP5ts+P3zV8eEI=
ARC-Authentication-Results: i=2;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Zgsq+Tni;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.208.169 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b008db1662so11574991fa.1
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 12:11:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797970304; cv=none;
        d=google.com; s=arc-20260327;
        b=JJ4aLHJ4LWRwJHoWn5K6QyWjRz5mEKcpqeEuRG3boHZpjQoG5JGXrIXGDp6KumMn9s
         cWmtDYc9UH23B2Mas+vTsJ6Qpjs8qX8zah+ghH7B1FAuWaCVIwg1OGEuG9L+/4ge8SIM
         CnMeyipqmI6J6ZjZqvR3koWFVOQct7kzwhIH63W1tjo0iFbG8f1NPShjlFvAAStFaNsL
         cPw3Oc1B5Xfgx/0hw2eVX6IWcvSHHtDi26XIkjxuTAxkTWbNsyFicf/adEIfKA+QFdDB
         yJHzI99R3koEU088ibfLNpTKvgDPz8JirjgjPzRn0tOlSJqfyXo9kizfCNMP/OzVtFRU
         91mA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qr1AjT/W+QDdKZKgRFoS0a5F3uufhOXyU/d7jrcAWIs=;
        fh=7lYDwCsi7EXO2KUYGcNea7/WS1oHBWuwOO3qtiEdMZc=;
        b=bb1bVkQjulP2F//5VOQdS25iyZRJ1+K6brlI56s/7lugGHkl+0igAi4Zuuc+hCRsKA
         zt01frZBF5Gy2tto5u0L0aFQwHnyizkYyW8dTcLyRbuLmRzCJQ8FoCjHDivuAzPp74GO
         zrIl1mJpogqoG8jB3OuuZDLk8X08c0dLfOuAiF3Ny6xfXePSSPc4twIpLDqIedcubDdr
         QH+Nnt926M9R10yXB7Gze0q/voay0w32kVfHKJqOV9XzCUTrHO9U5Ff5NjEy1dVufHDB
         KOr9M2YAXk7Wqvc5gOmm7Z8wF9W0kzJZQnpMHBhvjN2w6VTBSEIAoGEqGfOjtvo3/pAh
         4SFQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970304; x=1798575104; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qr1AjT/W+QDdKZKgRFoS0a5F3uufhOXyU/d7jrcAWIs=;
        b=Zgsq+TniKoZ4VvhhCjzppIX43JV30IE6cxp8lbGibI7ytJR2FvACd0fsAGKHtkSscF
         CnnTzVdHJ4bSiNX8F6AeH6NCqkD9YZaUfHQWo8i7DXFv4HbzAGxTcN1OittZIXA369UM
         n/D4LTeEwsZ4Ugi8ze/zKRQRXqpD5FwqF2lkyqv7ASOpJNSkfrN52vDE4DFxLusAU0li
         fQmGL1wYyKfMzcTRIz4OCjdVs1wKOu5AlV6FAPhdFEmrxFhLkSlisGG3YAMzR1+LL2/D
         +dnBvzovb259Y2rvakI50aVM4/CmTKXrztBgycl5QcKo/iSZpQSnE5o/OwqM5wv7k5pQ
         JC2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970304; x=1798575104;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qr1AjT/W+QDdKZKgRFoS0a5F3uufhOXyU/d7jrcAWIs=;
        b=rmK2g2z/koeIGrmXCmXScQ7+kcbXs5nD9oAm6Vf/G5sHwAHxTVBDe2yzgr8Y0BXZqU
         a4g40fCB9Co9McNpvTPPyLvO7RUQwsuzFT9DxjpgKxPkSMpvK/8RIjJdpjszQLvTRUDI
         7vniYJ6rV03SiEZ7xjpZIoaPc2imuk8XTJ9N9LAPYOt1fJSearR38j82sP5AOjyl7cu1
         0P1ya7JbGixoxmMq0rqs2oL3cLTMCXq1BQDdFWlOu23f8HLS0DyVKL2i42CwpKh78T69
         ZVZGNG4jT7Ucv6B1a3kiC3pTPmjySCiFE6SE3TyMvHbWbGMQrqr7uwCK/oY9jqldQgAf
         Sv4Q==
X-Forwarded-Encrypted: i=1; AL+hErHX2G82J/6eU/0cMBCYW4JgWj7253BtNFcCtOHKyVNK5TsTlAKXCk0bHCArNsJOhksgWZD9xG2YVw==@kvack.org
X-Gm-Message-State: AB4q+uHsH3/KzsAhE1OjgH6b599keOF744/XdGZmEGqDncjwOr48KYX9
	uKW/BM24mfnlKUjXhmMNV7vvRvFl8fauLxoewOe73mrMzerfni47q30wAsTQeurFDRj12m3Okxg
	65SeRGXATyAtDzkgraBsZRQe6dXgA/1I=
X-Gm-Gg: AZFdTZeXJix+UFpPbzaCohJraB9l7Fh8jkXAtwsWR2/PhcaS+7RthA/x71chW6FNyoN
	X2VjdaWXB/lu9y/DuTl4FCkRZ2zCquqAjWoj0dCIvY35P/zopwPJEXL4Lf1qih699mvpgIY2TQI
	B9RtKx+PRVBUtpAEzXfGaM+LyZYkg5uodSFLkgUycA8fTcm/fJfPasogmswPrQJ8zW5fFezGBrq
	6gyS/6mzn0WefElOF0Uq6EyWiSKqtS1rQo86TMZCpLq1NVABlUVSakKOVvLx/8WblomFRio/2fb
	ntEA0XSeHHu7jRxU5FClpi8WkqvJDtFUgXbp9UTnYbe+SghwCzZYTrbwi/unLFMmQAAfoBJX0Rn
	vTdaP2uXSsIxrlejqXpf63O8E0XogzTaJtHRtYebM4SnaN3aZN0G4VA1b9w==
X-Received: by 2002:a05:651c:211c:b0:3c3:a938:164d with SMTP id
 38308e7fff4ca-3c3a938172bmr17971fa.1.1797970303993; Tue, 22 Dec 2026 12:11:43
 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com> <ayq3lrKLGJKSF6eq@google.com>
In-Reply-To: <ayq3lrKLGJKSF6eq@google.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Tue, 22 Dec 2026 12:11:29 -0800
X-Gm-Features: Aa3M54qiVZ4IbWCZt1MZjLVOHcdkFR1eobqzPO7ESPuUbFBy4R1-wd_qPxYWvzs
Message-ID: <CACpmpofnM+VO8U6XbusUmezbbW7hi4Qz1TQnmTGPMbu1OTpRrw@mail.gmail.com>
Subject: Re: [PATCH v8 00/10] Batched zswap_store() framework with compression batching
To: Yosry Ahmed <yosry@kernel.org>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, baohua@kernel.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-HE-Meta: U2FsdGVkX1+G8u8+y2ivvcCMqM0L+Vyg+60M0zZ/N+fax5PM+CZt9ogJF6nFLPxK4Jg8HdTqBoaAbMAcyc1oFFWYVjU9u5CBRH4TE8HC8/8suFge+EcsyV27ruNG9RYUFTokqOa3paniaw+nncxUK3xf58UZauaiQcjT6qJU98ypIzdy4Tzu5QgS5GzuCPSqrbcwpsaWBJwUvnCpAeJSKVM/455tpzH21WR2Q2K4H8YhzkTj40AZZah/OvP7g9Udu06t9VAv8ievx1FnbfiF/bJ4f4APDnATgbQZym4LfdXk34+03FNLSgct8caZuSCgezOYX7zVRK2WfMuYkGKOQYy39ZnLVuvz4Fbj7swc766I5nD/8xwLxq3Zh0PRi31pDx5YjrlDCM71EhaGleYfqJA/aDW9tzufCegD7DmvKmfCWw9CVsZuAjsjv8dD7gGkpeEXz7Fffsbla8Gh1f3j9VetrIMTGzdvfQLv4yYSPDCu3WExv1HoPxt6RyaZOfm614cp0GHCBCwdheIIdSuSPLTFibjLzlAtPmgrIdNVJH7KF5S6edj5EwYRpEPRF/AHlAVimXom/Gc1XIG+0lsan5o5P6LMnVNcX8e/X21kA4MX6wZ/cXcIKq7HkdDlzYYwZ8ppEz3P0oTlJPv+xYkhBn8OU6zVTgcwMhrHQCn+61k02drAo3iG6leVKAyxCRk1mnJmbaWtkjpWSYeVRkvTAnLxhOckynJz/KgAxkoRsEw5sn5t0CfXGBmLkv/YhvLMZW7dzDyPYjsxdn2hDXH0gyPF7553dcgL70CMOYARaqtbk906tUQJFH0felcOoSsqfSnfaIbfgsh2n08K+41idBtwH5UfhnwcwxFvdZ3MiZ5LB7sn1UF6dal/ydo2m+IISaUg8xNQk4QOWavC3nAb0LwjYUQx055mXsQSOLO0epucvSJn0TBjtyiu9nFCo/hm0Q64dCsjJiSkNJX+veq
 jsRxO3Dg
 YJN10KCM++SAkNVhKPoQ9I/TwKMNHtXi+Ha3zlow+k3vM040ReEDu8xAANp04GZ1HUT5QfM8xR8qZA+RyN9KJKhgwDOgQPF9afe7Pq0pbIo5tBexEaPH2SA9T0Cwc0mBU+B6ytcQrsLkcksXuB2uvgJZfDfeX/ILKY0oj66cuHjhwGL3Hk5/Aw06PcojCg02JDs+DywCtedWXH9Qor0wujqD/PW1Ki3R1cv0k+5LR/ivxY9UOTUMFIY48tLiKoAM+r/Rpoz7wvAAAuXB/Y2FfBqplDzRm2s7lnPinQLqTtoyaPfbwfd+exD5TBXd5+Hp4vYNKKHswtqnd0ctZUOCLNAo43RQK3OYCeAF2gYU5AU3Pf6XPig6YQ6H2wSmVYU/9EWpkaHHXx+CYngWW6bXlRAUK8GoJRsy70D4dBQZkN+rFtc/V4iL6+j9qFuLAZpXc99w3uOpTEaocwqt5ZB3CGM9NPAiWssgakiWfRdtJlBkn9Uz+ObRyG/FmWId4tzTlPa7IuuugqC3ezLWJNGAsUUYRnLPG52QZvsFyhh2IoY4asobilrP1af+dxPVz7IxT4uBlxbQg8Vhwasjrf9/AyQLvVfxVTQjKs3IWQw/IdcOYncIH7dpMB7v5bk05ydIXicClgbFLbn5zNnc46LWekh1xNgs9c4WRKvb1i1Isx3P0JWUWlT9z/jH65A==
X-Stat-Signature: adqt58pcna4j1x1bzyb8dydtjt5nhoao
X-Rspam-User:
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag-Orig: 1797970305-905713
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: B01C620013
X-HE-Tag: 1797970308-199453
X-HE-Meta: U2FsdGVkX190C+/HBTwJnKCqsNXo8S1ifiCN74xw07oY4PUbkhoW3eN8JHIr6pU3CwaDMCHGCjogIM0hms4MrmekVn3rv+7sdxbs0tU8qEll8UITxvvuyAUs8gYmUjnMDQ5u/VWYn46jvffz5O0KxQN4EcJm5c5KYG07ykOzQE3xlHqR183iYEOZJobvDzEgMnfCF+z0Q8bmoGl4vNu738CIPETiOtUnG67GJEX+cJdWtg2scVhkvPNsXPTUXSsmLs6PLOuNLAda1kJC19CrDeZSW7+ltej7oWeb7hqpH1H0jYS0ew90hIY/10BvGyy+abU/Q1fcMM9f4i3gWK0ANwdYFbgVAk1JFzEE5/+0z19KbjkUd03SYOIkuc7ZCaDolIZNzSf6zldYGyH8dX34DulgWLpbh2kn+eH/wwXssG1G9JNhliBFQ+6A8TuL/afd2OIR+Rm51OHYary2bb+llZSoHpLuYVLU1UvoUq96zzSmtTlEyAB/mrgm+sybmBiNKruOfdzdnejW5dT4GeGyUwz4yR0UoyEKbLwUwnSOlNm9own7r8qriC8sJPM01MqIMNydZxEpt51NsMPyEIk+p0zzqS1xUs/oBgRF4DnA3uE6ci8gRCZsLwZJwvUIsHRnofY6mv45ILazngdOoXvzvc4Dl1dwVrqMUQgl5FW1a8ST2dUHnRLR3nyxKF4skZYqHq6ph+j8JZ3To/ktw4NhnV0YlcLeS4dtG+72RG7d4S8doYjvjzxdCtTxH+g2t6Faqk4wjw+pBCfa8d+Pgdu8BJVp7qCoZxwfRHkXtbEqJ/vOIWx1E1PkLuo//tqhKeQlI14uLqFgVALhK/kGvNS9ZYSrYF7Q7mLMChZH2d4KTC4XsjzPBoTKs877V3xW/AdwLb/pJ9dF+qkO9loMAC08bE7swFDV6MDC7gVkEHZT3p22zVHF9hRafwFv9SPfe65buH/IgRmn/erun6Npwk5
 wCeEGzn9
 pHWW3vu0lLKm9+PAp7AJAnYz3HZkQbZvdTFXDGY6eK/WzYiop+3dD8R2gKWjVZxWwCbrb/RIIUUhs+pp4H5kBHhQIA/L7KFj2sStokQokezZIM++RyoRIFWSkh0I5BojVCZAvN/PhQvfjmpK24yWcemBp0eEZOZxgWaeHUx2m4PAzHCfhvnq6K2+5vJ64D2MdQK/4qEHxzhz+Ju5ymLJDK/W8L3yk88UNh6jN7dMvOFRyRpwGDf/sIjJOgRiFezcG3VvulJQzvI35auyugpM2ijiZns7pizKPEt+oGCfduBglAVPjxuwWW9rrvEvKfZF7+tbGtK/j2KP/skp1Sk1N6m7pwbyyZa31/KQmuS1Az0Zb4f70+goyPHIIkQm/o2TZvCO9RfBH9i61efgICui4BytXZppqHd1E1eo0xe4ynNPkjdDdssJg2qbeeA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 9:53=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> On Sun, Dec 20, 2026 at 10:42:28PM -0800, Kanchana P. Sridhar wrote:
> >
> > v8: Batched zswap_store() framework with compression batching
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> [..]
>
> > (B) Kernel build benchmark, ZSTD, on 94 CPUs with cgroup memory.high=3D=
 7G, tmpfs:
> >     =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D
> >     32kB, 64kB, 128kB, 2048kB mTHP sizes enabled:
> >     =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >
> >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >  Kernel build            mm-unstable    v8 zswap compress        Gain
> >  allmodconfig, -j 94      12-17-2026         batching             v8
> >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >  real_s                       792.40             786.93         -0.69%
> >  user_s                    45,218.93          45,223.00         +0.01%
> >  sys_s                     19,609.18          19,056.00         -2.82%
> >  zswpout                 308,609,490        302,862,583         -1.86%
> >  zswpin                  149,674,096        146,199,176         -2.32%
> >  pgmajfault              147,704,752        144,205,190         -2.37%
> >  zswpwb                            0                  0
> >  m32_zswpout                 770,122            779,214         +1.18%
> >  m64_zswpout                 527,230            532,531         +1.01%
> >  m128_zswpout                567,832            577,849         +1.76%
> >  m2048_zswpout               238,916            233,277         -2.36%
> >  mthp_swpout_fb                    0                  0
> >  mthp_zswp_pct                50.26%             50.41%
> >  high_events               1,509,536          1,476,912         -2.16%
> >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >
> >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
> >  Kernel build, 94 processes: vmstats & zswap stats:
> >
> >                                mm-unstable      v8 zswap compress
> >                                 12-17-2026               batching
> >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
> >  pswpin                                  0                      0
> >  pswpout                                 0                      0
> >  zswpin                        149,674,096            146,199,176
> >  zswpout                       308,609,490            302,862,583
> >  zswpwb                                  0                      0
> >  pgmajfault                    147,836,759            144,337,101
> >  32kB-alloc                      3,132,638              3,131,813
> >  32kB-zswpout                      770,122                779,214
> >  32kB-swpout                             0                      0
> >  32kB-swpout-fallback                    0                      0
> >  64kB-alloc                      2,908,235              2,909,640
> >  64kB-zswpout                      527,230                532,531
> >  64kB-swpout                             0                      0
> >  64kB-swpout-fallback                    0                      0
> >  128kB-alloc                     2,581,200              2,581,140
> >  128kB-zswpout                     567,832                577,849
> >  128kB-swpout                            0                      0
> >  128kB-swpout-fallback                   0                      0
> >  2048kB-alloc                    1,564,567              1,564,578
> >  2048kB-zswpout                    238,916                233,277
> >  2048kB-swpout                           0                      0
> >  2048kB-swpout-fallback                  0                      0
> >  zswap_pool_total_size                   0                      0
> >  zswap_pool_limit_hit                    0                      0
> >  zswap_written_back_pages                0                      0
> >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
>
> I had my LLM try to reproduce these results and do a deep dive on the
> source of improvements, please see the report below, which makes sense
> to me and is inline with what I have been saying.
>
> TL;DR: Most kernel build improvement (which is minor, but still an
> improvement) comes from patch 2, and there are minor improvements from
> patch 4 that are observable via perf, but do not really move the needle
> on kernel builds.
>
> Please send patches 1-4 (and address prior feedback on them) and drop
> the rest, otherwise my NAK stands. I don't plan to spend more time
> discussing, reviewing or testing this series until that happens. I asked
> for this too many times at this point.
>
> LLM report:
>
> I tried to reproduce the v8 kernel build results on Sapphire Rapids
> (pinned to 96 CPUs on one NUMA node), matching the setup in the cover
> letter (linux-7.4-rc6 allmodconfig, make -j 94 on tmpfs, memory.high=3D7G=
,
> ZSTD, shrinker disabled, mTHP 32/64/128/2048kB).
>
> 1) Base vs full series (means across 8 runs each, with CoV%):
>
> metric        base (CoV)        full (CoV)       delta
> --------------------------------------------------------
> real (s)      1372.3 (6.1%)     1390.8 (1.6%)    +1.35%
> user (s)     51440.6 (0.1%)    51468.1 (0.1%)    +0.05%
> sys (s)      29278.8 (2.0%)    29147.9 (2.3%)    -0.45%
> zswpout       374.1M (1.9%)     377.1M (1.8%)    +0.80%
> zswpin        172.9M (3.7%)     177.4M (3.9%)    +2.61%
> pgmajfault    174.1M (3.9%)     178.8M (3.8%)    +2.71%
> high events    2.00M (6.9%)      2.06M (2.4%)    +3.44%
>

Hi Yosry,

Thanks for sharing this. A quick observation: there is a significant
slowdown in base metrics, as compared to what I see. Are you fixing
the CPU frequency, if so, can you share the frequency at which the
cores are running?

My kernel build results (base): real 792.4s / user 45,218.93s / sys 19,609.=
18s
Your kernel build results (base): real 1372.3s (-73.18%) / user
51440.6s (-13.76%) / sys 29278.8s (-49.31%)

Thanks,
Kanchana

> I couldn't reproduce the wall-time, swap-volume, or page-fault
> improvements from the cover letter, likely due to run-to-run
> variance: even consecutive runs of the same baseline kernel varied
> by up to 5% in zswpout, 10% in zswpin, and 12% in real time. Since
> raw sys time tracks swap volume closely (~1,600s swing across runs),
> a ~2% drop in swap/fault counters also accounts for most of the
> cover letter's -2.82% raw sys time delta.
>
> However, adjusting sys time for total zswap pages (zswpout + zswpin,
> accounting for the fixed non-zswap sys time of the build) does show
> a ~1.6% (~470s) sys time reduction on full vs base.
>
> 2) Patch-by-patch bisection:
>
> Bisecting across the series shows that the entire ~1.6% reduction
> already appears at patch 2 (storing nid in zswap_entry and switching
> to node-agnostic kmem_cache_alloc()), with patches 3-10 adding no
> further measurable improvement on ZSTD (all values are means):
>
> kernel     n   real(s)   sys(s)   zswpout  zswpin  s/Mpg*  adj sys**
> ---------------------------------------------------------------------
> base       8   1372.3   29278.8   374.1M   172.9M  53.54      --
> patch 2    4   1409.6   29163.8   377.4M   177.7M  52.53    -1.65%
> patch 3    4   1397.8   28517.5   368.4M   169.1M  53.06    -1.14%
> patch 4    4   1426.6   28427.7   368.5M   169.9M  52.81    -1.58%
> patch 5    4   1412.6   28935.9   374.7M   174.6M  52.68    -1.52%
> full       8   1390.8   29147.9   377.1M   177.4M  52.57    -1.60%
>
> *  sys seconds per million zswap pages (zswpout + zswpin).
> ** sys time delta vs base at equal (zswpout + zswpin) volume.
>
> In particular, full vs patch 2 is +0.05% (+15s, well within noise).
> So on ZSTD, the batching framework and compression batching patches
> (patches 3-10) do not show a measurable kernel build win over
> patch 2 alone.
>
> Profiling zswap_store() with perf explains why: zstd_compress()
> accounts for ~94% of zswap_store(), leaving only ~6% for everything
> else. Patch 4 does cut list_lru_add() and zswap_stored_pages
> overhead inside that remaining ~6% (shrinking total non-ZSTD work
> in zswap_store() by ~20%), which could matter more with faster
> compressors (e.g. LZ4 or hardware accelerators), but with ZSTD it
> is too small to move end-to-end kernel build time.


