Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32031606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 01:14:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KvUv5pQ5
Received: by kanga.kvack.org (Postfix)
	id 3801E6B05B3; Tue, 22 Dec 2026 20:14:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 331B86B05B4; Tue, 22 Dec 2026 20:14:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 26DD26B05B5; Tue, 22 Dec 2026 20:14:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 06E836B05B3
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:14:51 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 88B8AC0527
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:14:50 +0000 (UTC)
X-FDA: 85573478340.13.900DEE6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id DF21E40008
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:14:48 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KvUv5pQ5;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797988489;
	b=ENMDD6O2MO46t0WU9MxbpWZ+WD5GzOC41wgBUOTF3KXm5WnTiWWLYpuwhA2eo1RXvo1E/Z
	visM4ySD3Rx5QEMOPTQQkPtqdxukLEDFftRUPIBPPkqTANvT1nqr9DLEvaBnCpy0Ik9PTd
	kFZGcoy8NloCe2lDg2grIKenMGarDcE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797988489;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=p4wl4Pb+Z1UeTlTupSccZV+tSbr3RkbeALlgmtcyeEw=;
	b=to9LLBgUNM3cBNDS3NQhbCJFMgKj4lzxWOylypGMO769TkHILX7dIrGisvTDcUg1xJ30JE
	692wKGYt7OMpvBRz72S48DV7mxitet5k7Tp61NVeNk8wAFylfGPrBQMY6CaxZrG0MCSfr2
	PMf8C2iJHrsYcIDvviQ5azAff7wqJIs=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KvUv5pQ5;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 15CF660D1D;
	Wed, 23 Dec 2026 01:14:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F5151F000D9;
	Wed, 23 Dec 2026 01:14:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797988487;
	bh=p4wl4Pb+Z1UeTlTupSccZV+tSbr3RkbeALlgmtcyeEw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KvUv5pQ5UFdF50xmna5frQlaXHwmk47nny1XYXWCTJ05Go+dafvkHB8eGcwMwS1md
	 jbQJFke+3cYPlotsopV6+azv+L1k7z3U/IIHkS4f/pyaIn9glxqoA6YUEOu0yEn1wn
	 /GrOysJ4dOZe4ItnDXt6Mkemj/8ZjGIQc8YWbkVQaon4wWMtZTRssqQW57a0DRXk5u
	 assDd65M+ApyeJF4Avy8MIm91YZX9Gj38F7RTCDvqC/RI1lNVFM3FF+QMnGBwtqMah
	 eO/D44INGELQ/1dSKaa58gbkxTZsDEUu3S0ojsvWKAAEnJ2ndVLpX+wzBwUWffNOVI
	 kll34wVAfqoNw==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	rostedt@goodmis.org,
	linux-trace-kernel@vger.kernel.org,
	kunwu.chan@gmail.com
Subject: Re: [PATCH v3] mm/damon/core: add damos_quota_goal tracepoint
Date: Tue, 22 Dec 2026 17:14:39 -0800
Message-ID: <20261223011440.25745-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223004327.99638-1-ravis.opensrc@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ordkwx31q7a6gyayniexemsdpfn1xn6b
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: DF21E40008
X-HE-Tag: 1797988488-899258
X-HE-Meta: U2FsdGVkX18AWt1Um+zGUJZ/89RQIImIg2InXwfyMfa+YGhFgOA1hhVTEw2u6g9IQ3n7QVxEhAQbZebPmc5iqJccbDIB1KHJzeaO4/Mv7t/kAn8Oc4YBfSBBDNh/ZYOZzgapDdN3z1X4OD3ho4nMUFp9ezrbqjChvQ+slaI2C1wDGv1GrqEz5jWRw4JgxOTEoi7lwPFSyj6JfTtAWJueSjBsimvwsNaNmxa4udKNAMZybItbjbTz4B6YG83Zk523WdzxQAQ50tQsIg8dxW/O3cknPdFcEHt4jSy0prCSgzQTxlBvEHa2uqBHmyZ75aPrNM604Nufh9yqNKBUEmL0Ou6kjPaZkRdPf2uXDFMXOeQ9UVF6lvG2eXobVfY8M4xy8idHIDJuY9PMZxT/q9mB3B1zVwAtj6oNv2LBEdeVyDCJo5EQp2YI/1p4LZZ7XtjDBUcDhmK6iIjK/H55ShgdOETdCQdlXwetw2s60l2NyMSVliMbe8W+pvWI0QXAJ05z8gt+Rd71xrh4q0zN4YGDKQroSDlADPsg1/24QkXA0koPsF/Rx4KChuUWGJLEgcFAsQk8By80FxQ1wWGFjUnYQOcgZ8M3qU0auwuFgAv5ynLzSS2mjIPrEttvIpBj1X+7+w2SptXV5MKY87ycLOqV9Pr1voTePrW6JB21yQswPRxmXWs4t/Do9blP0P25BtdcNDl8NnepxaI/amrNlLbM/K2Bm0jfimANc4zYt0tO9TlVA22pp4kzGNDwocWW99Dc2iiiIt4bAsCrV1t8+Zp6TKosnfitVg/fVI9FRl46Iii1BmueXrzY1nK17Ppj+xGYzp/hgtc39N0Z4J2dFfAWTtxYjOLpXxDZX+DVhP36pFEktAoNqZcA4DRng8IpIMWUvaSFLEexCYBzvFFsPRZE8GcUFRfnNqmx7+rh5cbYS75Gk1xOuTo2AgoRXzeaNYhJajNzBeaT6/j3C5Sv0gj
 cGhcKs7c
 2jNf1WheGpoxHadxQlZtK3CP4SdDDomxQ+tSQgodWiyYUP4aTLmz4yVDoWTlZhumlci7j4XRQdBZ4oJp/jKhGkPdwY79ImRZ/4DMgjNDFuVSXrcBNQlyDCXJEArJmlY+yXSkg44mk5eCC8ItSJnq+Ymt6OTXQs12BCIQoJxbo4Nt50H8kCJn0p2Hzro8FjfcxvcyG78M0ICgEuShpexRTw+teCjKHq+51PfE638xraJBelZxQfEBxjrQsc2AhH5tWcwhmPNBtuSwPKeAsf3sJTLSvgyidUWACkaDfY6FlhruiXklJWgkjADNP26RA0skXadK6C7Z0GNlNMVV+4yHG++w3YJQZMICVTXz2N3f1+UGtTmj4LlmWtnduw/ZxksvccmkqumQcdW921cGcPmmOUy1Pdj39U1b2XYJuR+K3Y6e5RuyLciYgmG0Iuep9eMXIVobtjOcVSzfxbw0rf7/kS6mYMhcGVCD8E3LqmC8fkd++mPBVakH2Urhev6yLW9dTfLPM5/7YGqIKPemCzpIKrdyEqI1XO/yrdRU9pLOTENE+apXUWsHcjXgHY0jEj2i0FX9wLPclMjSODXQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 16:43:27 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

[...]
> Thanks, SJ. I'll leave the existing examples unchanged and
> shorten the field descriptions as suggested.

Sounds good, thank you for accepting my suggestions.  Looking forward to the
next version!


Thanks,
SJ

[...]

