Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D8E1606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 13:49:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E6sdK+J5
Received: by kanga.kvack.org (Postfix)
	id 7C3C56B071C; Fri, 11 Dec 2026 08:49:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 79B076B071D; Fri, 11 Dec 2026 08:49:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 689056B071E; Fri, 11 Dec 2026 08:49:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 458EF6B071C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:49:04 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C3BC01A09E2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:49:03 +0000 (UTC)
X-FDA: 85531833366.10.43FA28B
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	by imf30.hostedemail.com (Postfix) with ESMTP id E04898000D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:49:01 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=E6sdK+J5;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.131 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796996942;
	b=Q+Wazufh7Pva3jdQvjHBuR9zA0NPryy+IgGOJFrd3I5ukQoFkTKS83l8cSt3chV5QKWmPq
	891Ucs/JrRmK3UkrAyOdvjs4jLJDCjI2JYWd4gMkxPXUbSDqXposwYbeQt8xq0HjP0kURp
	boBRiHZrbbzfjOsKifDQ4d5krbnZ/sA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796996942;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NEA5rvI3uQySaO/0imd1L41ZYDICBzAODyIUqjTR/i8=;
	b=bAQeeRbCbekOhA8gPAq9GrvhkOQq9Nfc+HEjYWvjG/ukJpeIjvSGfYFdpoZj5s7IH2OeOi
	223oUWgNcVU/52tWx3L0u/L33uwPfZpTJfjXi50gu68uW6MAFpj5FFzBVCRxZ9HI6rwNib
	1Hye2NbJzVy2430tr+I5Q27NTipjo88=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=E6sdK+J5;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.131 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b56fd1ac34so20308a91.1
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 05:49:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996941; x=1797601741; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NEA5rvI3uQySaO/0imd1L41ZYDICBzAODyIUqjTR/i8=;
        b=E6sdK+J51Sm5sD8b7pJfKON/E4CTupabGenXO0jtk8Qtzf5AkFgBmEQTccyEuOOlzB
         8zkpHKdnfextrNHputdKGA64BSbx6Yvot/qdUTVM/OOtzTmXVbIlGO91QQsDUiwNiJy3
         CEgaMVa5aOaZzIvVX4ax+MMccNDKYJ4lfVKcIoZPd1cRN5yyGFoioh76V1lpAE3xPqll
         T2MireiCb0WGqs3h99vQrJy0oAjoHUtKFs/wy3s3GTmTiKJD0fBD8EmzZNHuXZFvbqnV
         rr+fJbxDhuB6uAM96PvVfqUf5WXPASvYM9aX6iVQ8Hm5F8FKffGPn8EmsJpGEeIKQ8yq
         xDsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996941; x=1797601741;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NEA5rvI3uQySaO/0imd1L41ZYDICBzAODyIUqjTR/i8=;
        b=Q82Ajh8ngoswMRHA24sfb2XUNSSbi9XbJjJBRSBXjirKQm6QtebXt5BQ/88Zq3Lr7Q
         dz7BZkSiy4XgAGriXs/JfJQOvg1ZlYEhxRMKWFz1o7XI6iRTGxEciiXMDGOgMeffdIoF
         vAC0+mVHmWJuqqw11qcKDU98jgm3qRTJuFaw3/JvFDXp2r0dQOnlp5xIVq5/nVhOSkTl
         8GC3VkgetZghtmN9x9fjt+57gwoPl6ds/Bsj+TgKTRwCd16ThLjJVqZzsQfW/Nk+WEs3
         4LK/vXZD5hWdlHiJQD1nzjUsq+7pkV9uEjtUF9P/GGNDOcvKnRwgMe6Pboa8UsaGqNsy
         M6Mw==
X-Forwarded-Encrypted: i=1; AL+hErFwbYNUsnE1WY98528aI8iD8DmygkAr9PbqlIDKsm1yTmcuyoeow8hippLzMV19xZqNtox2Drdj8g==@kvack.org
X-Gm-Message-State: AB4q+uHWPnlJYOx5z9Bsha0J6EPTpEbC3sautoYxxPqza2SpugIAHS0F
	5wo08m4gbWKuEFuN7LzzuPr0V2haiI4tmNv5L3FfF0Z92N5Fy/EeiRGX
X-Gm-Gg: AZFdTZe8PT+zWfZuqqjrrf42Ndcms0qc4ZXBYM7dYVI3TpzOEVMtnBdBZQZCnSuDxhI
	D3MQfiQmJnDeyh+nT+PeT9VXYdHSylNJ+9GHNLYcjJeQSArqQ4NGM6fbMZFcWBaFiKmLPWMR3rQ
	gf4nLr5dMrrOk3bh9bDLJfH2XshaHDKCdPP+ZXPSJBap4Bf0NYHdVlfXZJyzb4VAxd47mqBJumN
	/PM1CKkOQSBQPZA0i8XZmdcUlXZXflmEbBVhaUce+1IKuwQJoa+axGlF6R4T6XdzX1N76sU1Kim
	WZRNf5loFqonwG2aP7Cakw34dhjpm12lrDZPl0ydX97PQXUhtkQrqRGvZIbGR67OpTeUJdpIf9/
	NJGb3w7fkVnk5SCynKdAw4+BQV9QeLsfZvYtjuKs3qIGc7AVnHH6vLiDFH/h1dBQM/DG36VnRYd
	tusW+E88uNF/Rs7rnWpSY8wJjoMI55B7XlEeAxkUtHllo9n3sx3AA9AZlzHtJ565jhuxIAZwxNF
	9pmdvxKbPHrSjCMrCNr4ij8iy8fmmPLh21Igd1y/CGcdCCzpjGKeGmPLwRcOBAqCZbbxwJGSaiH
	vVIl8BT7wu4p+14ZaTfGp2A+PaUs2y0eyoc5x5oMadEjjpHAIP5HmfgBmmBeQJTwPUuPI1TKKHt
	a5vuycIADod85qrdnngTwGpuAwShdTZH2gM01jAXVjYhr4tsHFSeKfDXXxDSHpQ==
X-Received: by 2002:a17:90b:264d:b0:3a4:b509:88bd with SMTP id 98e67ed59e1d1-3b8c2c04aaamr1081736a91.2.1796996940424;
        Fri, 11 Dec 2026 05:49:00 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d577csm3837636a91.9.2026.12.11.05.48.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:49:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 1/5] mm/damon/core: fix 32-bit overflow in age
 conversion
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 11 Dec 2026 20:22:20 +1100
Message-Id: <179698094094.7.363436141837121443.b4-reply@b4>
To: liujinlong176@163.com
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Enze Li <enze.li@linux.dev>, linux-mm@kvack.org, 
 liujinlong <liujinlong@kylinos.cn>, SeongJae Park <sj@kernel.org>
In-Reply-To: <20261211030914.2026084-2-liujinlong176@163.com>
References: <20261211030914.2026084-1-liujinlong176@163.com>
 <20261211030914.2026084-2-liujinlong176@163.com>
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: s735rs8guwz4161iqubs7fwrbufsptsz
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DATE_IN_PAST_03_06,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E04898000D
X-HE-Tag: 1796996941-969542
X-HE-Meta: U2FsdGVkX18AFGgJnSAHrhFVFdOA4V0iMtpiZZOY6nSTCrfvCL6i174MQVwnmLhIwKBMcq64QOCirRjJE6v6tPmvvDvhP82wpnyVQfTw3GESsv1umcJmMwVNv2KV9uFGZO9GxURTwnZVKofXUHNHOU5luruK2Ei9m/0qnTXCdsmonwW180RSeHO/hGNI881y3X1WmI8YFyS29EBto/5klSo0Z+QknItaux7F7+M3DXFt7SSKX+tuh1PgIFqYt9z0ETQtKbTTpRvaH/ySd5A9Rjw6ok4k9e+7HM5bWSAl6RkXvzRCbbNEidtRSGtU9H1P/U8agKVLtaEYaJN5+ETSmCG9wWEQIHvkYrIMBHaltX19522jCdfl7xkEG0Du+2hl7kNq7neakm4YG+25/YI7D/GhMWHl/6qnNgTGHrUTNIj0aaVf8Bjw9fG8ZLKMOufwjhdIcP/kCJUmuASz5CYVv8s/p5ZlmL88GSYBfucmqYyJURiTqaVdTK2PfMQvBE4jKVcmvclB+6f+kJLBhP4eW9UKWYmNPb5Au+9AJ791quUZObZjrLETsYrDewSOGePQIVWbC1JrYWgStRdUGiPLBoIG/DS8+xJzJv4urYR0Ns6KyZFk7vimVWtcpQyjWmk6uE4kO1cQUs5fhPf0IcJtN8XbmaNTFwMrazLVWTQVjIxYwSMjCauUrVAhR9lDmCas6uSAJzR11oSwA0aFhblXIW2gBPCrqufq5s16dFNYHm7g6KrVmlpc171WgvMmgv112YlFmR0PfMmj5BG6y9z47UQMXprLGsjnxy2coYs26g6dDS8rV6sACCVAVzKHJHA27cAtU8om7F1tVaHpg8LtPzVbOaa1LCS78twDH/YIcCaBfaCxTkSIaa/DPBpXPR/h+O4d88nRiVibG5K8xknoLeGbrYITq8tiluUXihN8HfXta5E6gVhTaFpXkmyJge4yz3RzfUompfOFhqYmcuv
 RJoJkNaK
 L2uZ5RwlqS3tkO2LaVNh21+7XRwN5zJm0SKC3yROEDr4t7j33Tc6Uy0DSkzmREhUZQ4Q8Jn5l19Uh89oIHjobBlOGlEBz76scHWajGxOUyOEzetFO1zxBVGey7YavPo/+AvDM4yqxKHEKUoBkEVjaz+6OmTleVCVbGcJ4fm5w51VEeWIuWQY+fNXB/N0QWUaE6cTcPjIU3mmb+d0s6pWrHETqYy5AM/TL/tDeqoW2uKopV+48zoMdLF6blTc+i5ef3afjJ+ff1vp7tjm9IpsLXdCcf2RgErt4bakhfjVjwo1a+IgRcc1GamcEj0GyWrBdlza6wACsz88G5deUqQXv0gca2CGg3TW01aSlN6LJXI5oRXwnxK2eBRKyhsK6MwLPGhugWGiuM+D6SLb8ijiuR8P0ug132IewDsf9RhuLRmaondO7MuGQ7u+ZJuBg4KoChTBqqc0TQUNTjA71Gy2hoLNkYSP6E67VLawdHrv09uRudwbyCHBrVVRQm4TJaMn3iMNCnH+BbCGHNzBrzkh3KtQZKHCIGa+G6ysF0AsQMBuKYG37KDQXuf5YrwrMSEnFf38yrCpFUxLKph2Jk/+8keb67Bm2eAJSFF6pPRPsEk3U0ACN7+iBrTnIIpwaZAaXMiGhnPltkn4acyokQluS3zT/1dDizSBgDRp4eoOq3KNTAWxH9okYjSnzLrX5WoFElJJFJLalPyLb3HnvWDw2nkjfzu76HDm7Wz4DYm8THg2Z8no=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi liujinlong,

On Fri, 11 Dec 2026 11:09:10 +0800 liujinlong176@163.com wrote:

> Multiply in u64 and use div64_u64() for the division, which avoids the
> 32-bit __udivdi3 helper.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

