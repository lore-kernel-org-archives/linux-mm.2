Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 51435606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 16:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gHgwwwft
Received: by kanga.kvack.org (Postfix)
	id 656BB6B05B5; Sat, 12 Dec 2026 11:01:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 62E276B05B6; Sat, 12 Dec 2026 11:01:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 56B2E6B05B7; Sat, 12 Dec 2026 11:01:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3AD646B05B5
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:01:32 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id EC3D31C478D
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 16:01:30 +0000 (UTC)
X-FDA: 85535795940.13.3C2F165
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	by imf25.hostedemail.com (Postfix) with ESMTP id 42A3AA0019
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 16:01:28 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=gHgwwwft;
	spf=pass (imf25.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.134 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797091288;
	b=k++kMt3u8aXQTvq7b9v4ClBH6wiATRgaph7mcUYuVeRflc/kdSD8DkJhVT30VPnSraKD61
	xHXDOcfixolulHdHQWSlYA5HxYTk03V9Dejru/9cFmiXVocD6X8f8+yLOYuIaGwBTzGZ+r
	DBDi1z8NB9d7W7lMNpRqwelVWbZwbb8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797091288;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ynnELAAzkDCTfvfcC9K8I2Pp46JMtaAO5AZkMdvmP6Q=;
	b=lbY7+biuRDLZcU+5plnkRX8mw3+GNuSmI7TIY9VF7XFLTjEvNgMNPJ6deeqIEKyjgXIvx9
	x6RNfpd4xLqLgeLjsXhgNkiakeE9mWWrDh5WIPKF37+lNag11pcHsZw4d/i1ud4JeeMWiJ
	ZUyyeY+QWy1XHRixO2Yq3xlkDhzFVrU=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=gHgwwwft;
	spf=pass (imf25.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.134 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f08b80a840so11785685ad.1
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 08:01:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797091287; x=1797696087; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ynnELAAzkDCTfvfcC9K8I2Pp46JMtaAO5AZkMdvmP6Q=;
        b=gHgwwwftoL8qaM5UlO1NBr+oWctnoe25yLH5FYBvL8NIOhqZf8KlueHSWPz6lvNNun
         ktpG1CRHgjvD/mDEnIS9B78vXMNp6Cmy3Csfb3Tt1HlEszfRLiXVfEm5ovQ/hq58+wot
         AE57LVqdkHcMO6Nz/KRu/DgQObt8Hzsfg1BoU65F9bJTJ0t7Ma7DEY68Rmtvw6miTJJT
         lI2vpgow6RhbPyU7wq+aJpIqDrklkWatk0mSSSs0OsvjsLJPCSMat4pwm6WoDrHofTWl
         aGeFSv3ARrHXdbXKpD63x1WsOS9FZBpQWik1OnzzW2C0yBy7chZisjAOnvXT1aD087EX
         2mwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797091287; x=1797696087;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ynnELAAzkDCTfvfcC9K8I2Pp46JMtaAO5AZkMdvmP6Q=;
        b=t+NSpCGWmw+uGf3F0H0Im4UaycOLUghQ7cb2jeEBDbx4Pb1GOxKqSqzSJq+OZ4EABS
         fRcsnp/i4v3AlDv48QSpSEa6b6Qkmb75eQU3gbBd1UOUlIXotG3QK/4pO78UEqgB7PNP
         szJOzJlOHSbjiBNPG3ktiy5Fb1q/RNDNpY5kFGW9ltDblFsZkSRjKPZw0uLGfb3OirMF
         KmLuaPFcMVxTlmy+JSe4xEg16N5oHmQpbB2lmSq1oPKkBQ/U1P0uw/18DjKr6M02g3it
         XbfDGnNPGMJ2Seex0UOPy2YLWwmkx1nZ7Z90HAlfNwK+3Lf6I7q+asiXSPzis9Yv9Had
         vlCw==
X-Forwarded-Encrypted: i=1; AL+hErHyn8YkmxzUtERoIWL0+6tSPvQ98mWWR1180MiAYQOQPmnDctRTt1sU/FKFTFJ+He/tyeqfSDRfAg==@kvack.org
X-Gm-Message-State: APuU4Z+w4syGJJrk4OrR4mZNm4iMw8XqGD4/Um2/Mj3BszkP3qm6AqpA
	xXZRTLDDckSFhm0LIXiHtfOPddwW65SVNfTsCCrJuM3oeO6swQRTINx2
X-Gm-Gg: AZFdTZdw4NZ0T6PMNTRzWmZbzF5NY3RQ+tcc49VGRBV66j7nfCLQzqLXEWgFr1svkSJ
	QStylUNhf/UviecqXyFXt+J18Y+FxpqIMwUDALELN1Gboq3Uy+9ishooXRlZg+EGaFx4x+pl+yr
	r7j6NPLYz5Yatg7lL5paWf9Rl87U3Tp+C6Ax4mI3boHXXYQC0RpjH7h1kGq02niIq4xI8P5N65+
	our6NVSq+jr28gwbYzPetZOvAOtxI5TQ1AdMI4uIyHLnHqJF/PDDo4NU4PvGwGuEFpLvlrJynQ3
	kVuS5//0vD7LV/ytp6zR+TVuiFyGICrwmrg7s4l1JyUovvSA0i0k65NTthMjxlB6MMJ+eBmgqMb
	H3hVjogyTMbbf0WupzsKwBp7bBFZUy/moaaU98B24HLSLdMPsoX/Vz1Pe6SDrPZXCdHvNKNKaSv
	41K9vxsgjfko20SjRqpRvO730WN5hwcbc4QGDMfJC50zBiasIedtGrHqkeJUqysYY7aaKfNWfpG
	XR/IJk/vJiu9TzMwh/5OTpNku0sTdFG+9qAE2RMsuQIcjBm0qRCrvXrTvkRfMx5ZAK9I3ot1iz6
	dZnSnNmlEkzBgiRx8F/CXpNxc0MvPK9CTuSSl9QPlhc9B28H0lF0Yscm0W0aOBOXeYRfO99iuHK
	CTgxDV5ZI1bd6kCFJcc3NIw12+fTV0B6t3UqOF8goITtozu7ISM1LFRSlXLXF+Q==
X-Received: by 2002:a17:902:d50b:b0:2e9:3dd0:c8d with SMTP id d9443c01a7336-2f4a93e8745mr11312985ad.14.1797091286949;
        Sat, 12 Dec 2026 08:01:26 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f6esm5119075ad.24.2026.12.12.08.01.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:01:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH mm-hotfixes-unstable 2/2] mm/damon/paddr: return pfns
 covered address from damon_pa_phys_addr()
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 13 Dec 2026 02:59:08 +1100
Message-Id: <179709114890.5.10327300832805629412.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 linux-mm@kvack.org, mm-commits@vger.kernel.org, 
 Ravi Jonnalagadda <ravis.opensrc@gmail.com>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, stable@vger.kernel.org
In-Reply-To: <20261209142639.87202-3-sj@kernel.org>
References: <20261209142639.87202-1-sj@kernel.org>
 <20261209142639.87202-3-sj@kernel.org>
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 42A3AA0019
X-Rspam-User:
X-Stat-Signature: m87b53ry7ggkf7ufu6eby6g8udx856bb
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797091288-516852
X-HE-Meta: U2FsdGVkX18sr6PevRv234xFI+C1kBD7Xhv0aIVYC8zMsIfGrw9veinROWAMdOIhI7q8g/jYI02B+jEZqqCccJFbwYpwTXvtf5+ry5JyTEr+dq9wF2NhmDI7id8GpWaaH8DsIfnlRJpP2EQB2LK3n7E7/3Q0IYOo9nvU/w5C6dPYBth204JFrbkHxR6XiOrA16JElWJcOoXoXrNYYY0Gf8dxWW/phgkfrfeu/mCAaMCQ3nPgdTSWJKPOqJwzyXor80Z/H5HC/NpgaC+qBqlBYVVDitrqIKcUf45eJz5cEDs4QKe7bS4chztkag2yrPIq8OPtTxuvow3Nnc4ACrSLawy9OlLqqvhgBvmQ/iz0fFb8Ej0DrkEFQtJDnRytuhifjZeCwfLLB8cLDW54EP41nycMQ0Adfvn7PNQ12emE02gHWZvlYFv6iGsicjObvZSftGMFu6BQCa/JBznP3syfz3nelrO3If3GSnisSk5EPyQDNTD+/MLvcEIsNnDAwSXt99pGJktjBCvvhXOokfJQ5tenPB2mckNxnUcNh9JaFV5uTGFJ8sWJlQSJWvh/Bk8W8QoAe+sMmsGu9faV1ZE+YbOdw/dT9dklnJg5cwkBusT4JdMNs8mIERyy/91obsflFsYd0WJHh9sOoBzMBx1a78Yq8vqEwGidYJRVan6fBATK0wpx8SdZlaFs8g2LsdNrM2BUd1ym24Qt75G8rGepehdp6JS+bpCyPZ4FUun3EBkUeS3AcI7k7ByV3yumB2Jh9vHrDAehiPUv1dkFmSHj+koXwNPzzhs0RZIHdwgrPaYvrua9x1yCgkCPuPaTSHp9W24JcZYDRY6zXrDnlTqNz2rljLlphOl72YOOzi2NBALEwQqpJpvjJEGwHT+eNofcjKjF9MsehqnyoFhUdM882lO8PhBZXVFJt7BWAH+jE0D72mbBBgiVb2E7t3kp1nIfxQ7jYWVmrSc68vJJgln
 Fj2/l6l4
 JbyTtvpuUVhvwe3LWBbP86lFZoGp0RBz/AjcaFDqYZGTzVyl7DHY3jZJTJorKzfw4DAR8de5y6Zu1Kq7dX5BNuBJ8ZGIwBDLBxODiqgfYsiTmlbphJJj87CVBxk8ywocyXER040QCmqMnsEx1FQG6+FqV9P54SExql4cocD6qpBn/sfDo2kISbzmIrTlvwTl9dD4s6F/0ZXDUvpMcq5c5vYUBZEjeYACwWb45fXBjG6wGJVPqV1BDdu1qG6M7lETWXO/102kXi3zexrbgZet0a5j8I2dwUUfFgtIS2tYJn0l4DFdRJPN/i2P3DpCjDh1+FJi6LaAo1LFL6Zwwm5/PWEKgFJdE5bmUGQHOsJhjXxxye+4yr+MiU2DRuK2Ty0Z8jACk7kGmu+xvoooI3b1VLKYTsvP4U8naMaXjn/kvJFeimqFh9zwq0F1dhy7NgOXAdJuZjZU/UoV7ahlFF9ErgNWksL4OBSlkGM86oRZzd7kxmO+V3XU80MfbB/fiz33gWtjyZ/Kx8RxZMOrrJLdlqyb8JPByimMB/d35l+RRHdstn3evCQ95JRXQUonMzFWBAP+8AJhpJvPkz5BhVd/JHLUkbgLzaG7gtz/lshkhmkKfLszucDSf2CGksCcURsh0b7ggO0Hufa3cz4XK0VE+j6T4GMeirEEgAJ7neqgCgk7bjrt7E+k6El1BSUuXNgGVWRUr+ngTrBi6K2UZ+OWnK5S2f0W4hlwcGnXqIcS6udOBOf+5gdeH07N0x4/MLwe/WQ2vtV1XZcHa/AcYVQUjinZG7tkCUKF5BzyuSVgantHx64P6k6DoUHTfvA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ,

On Wed, 09 Dec 2026 06:26:38 -0800 SJ Park wrote:

> Fix the issue by setting an upper limit of the physical addresses.  The
> limit is set to the highest address that pfn-based conversion can be
> done without the information loss.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

