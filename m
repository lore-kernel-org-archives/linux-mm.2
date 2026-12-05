Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 20DF4606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 22:34:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=X6LGdtUw
Received: by kanga.kvack.org (Postfix)
	id 081D66B05B2; Sat,  5 Dec 2026 17:34:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 033216B05B3; Sat,  5 Dec 2026 17:34:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E8ADC6B05B4; Sat,  5 Dec 2026 17:34:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BEC186B05B2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:34:09 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id D56F71405B9
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 22:34:05 +0000 (UTC)
X-FDA: 85511383650.06.D19015A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 08C9EA0013
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 22:34:03 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=X6LGdtUw;
	spf=pass (imf15.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796510044;
	b=UXFZPlrAXYlJjjULdrxMesUc//DZ/kpuZQ8VaPqTD+R3LmymHZ+Wr56e5UOdKt49ZGSARP
	+BwGJuXxyg0aLBqToFJ9WDiZ0IT7Lq7EojQ5Yt2Xu4guSC2UfpGz0EBRJBibFFbQUkl8aS
	urBMdgQgq8d8P8FLj7G3Pzlj/DSt3xU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796510044;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5EZOXkmw+nV7KvQqGZBYWku71h/JtH/iASIsIBXtSBg=;
	b=xsD669ROohpXsyaCPWJKfdvvIPpybBHCZF3k43UJ9PsYusPgdkbzm9Z0eLf8VVUYGrI+dl
	JDK4JAP8CzqSGym4BQsVKyAsvjNJvOVHsOumkMtgSEWiZu0qeIer1oeaxN5eeCnTxSex3s
	UtzT/VA07oHw8RYe3CnuhZ+82DRjB48=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=X6LGdtUw;
	spf=pass (imf15.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DD60140BE2;
	Sat,  5 Dec 2026 22:34:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 943291F0092B;
	Sat,  5 Dec 2026 22:34:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796510042;
	bh=5EZOXkmw+nV7KvQqGZBYWku71h/JtH/iASIsIBXtSBg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=X6LGdtUw6zQhEs8vNH439oU7dctvGVh1l0LLhGWSPv2mxK9R1CT+5ForOlR8SbHMv
	 1jM1FotnqsbBzXU23UVJy3+5MKAnHFPzZFo8ybagl+W6aZNZszW9DJJNx+E9BpAOh3
	 Em7NirQS5uiHUz2Of7tYBmM4PsjQsmfvn1Y0C5hw=
Date: Sat, 5 Dec 2026 14:34:01 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Ziheng Wei <zihengw03@163.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] lib/test_hmm: hold devmem_lock in
 dmirror_fops_release()
Message-Id: <20261205143401.46fc7200cfde7914ca7e34a6@linux-foundation.org>
In-Reply-To: <20261205074354.83986-1-zihengw03@163.com>
References: <20261205074354.83986-1-zihengw03@163.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 08C9EA0013
X-Rspamd-Server: rspam03
X-Stat-Signature: kfyxwq5uu8obgschegprxsfty17rwamb
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796510043-632184
X-HE-Meta: U2FsdGVkX18YW1Zs3oLBBeDb7KpnG+clVDmOqv/gVz26zy281VJ8GHtqlbYy12MElRX2R0Cf4iqvVmvvWEH61zTA0qrSU56oOWGV3awAOgqwAfmTOLgEpEz9cTP1Uc/bOYyoQxeAovMOEMV6VZ8uTk8ZNxa/NOjQFaNHiRupUKETgS2vusny3SNMcE0zYKZ31Vqal73YW+imoNBvdqudBa/OOhlofFOBEACmJWOo/wNx4BvbFBv1dSvf4tepU+fotBZ8l2xcn2fsxeDFgzUAxHByJMuSQ7fOajXX/CaRUzhePz7WUutseXvIVSIgSysvdjDBzv+nh8ppy0vKrQQzwChF/sBxENlX8Czy+gaWdU2jwrXRX+PpNVYx6NX+hmJfWo+RQcvqDcqhev7UyIZq0TwMwhbj9OwLnbn/hfCh+fWS4tx18ntRdRmOPjJ3+rXJ4r665YSRkKAB6Lxoq9gkCSWBv/Tcc1d48+8jKJvsCoET12P3PHaB+mjwZTh/kJKPd+KdNO45AYo7dFbf2AfBFiPHkySGVp/smckUVgkxhgoBZphquHcgLuib9KNnFeCbGqVJKkSIYwu7nzMH5LRGctD2thLveE7pgUUVLX+AxnQpSB39fsReM/1MaJRefCSQ1+BdHJZJl2ivLNiOO0ZKxV1lBjcNZtrkIVJwZfJgUaUGXg4RQniu2vwe/23ZtZG/EQiYAWSyMyR92hpjvurRxGyyWqM60qKRROpunlxopFNtvCEBtlix4qC2OtGq3w1P05j/u9/cLn9uuLFm2Q0DIXq1mExl7ZemPl6ADm5l6uJcfL88Zz+H8ldhM5cujH1GBi2sjYrACU++3kNhO/+Mbz7m4KSZ5frIvB50FBpE4jNl1JZQPGCd/3F9wDfsatfSh+EXE/d9o1CLyjNIk/fe7lWNfwjRm6edYWFRpOO/xU6YV2zFB1efYb9oh3lC0qT8WvLpQslonr8nzedOOSi
 vmpakb4m
 nTIZGrvmvdoQ8YRxvISIBAjirWb16ucOE/lEjozrsH5nZN6o91S6c/sWKFSVmt0SorE3uj4ot4uamV/c9levcLOlvT1L8WqaPLyT6Zt/+/NMA7KIXGSZXM8gOPndi8xPrkOsbpEpIuO3S9QzxbWzLwp0OJhQ+2eMNdcg/V8rosx68ACOrPto2zhFJ0bjQkz+7+KB/im5fqUrQ16F0Ri7BapkBsZtSL25smWZgIjcEjT2PTbfC0N6Zh3ybnoYmBu+eo95L/LqsuOkJESlzSFp/d4Ebut4Ww9WBU6RZLoEGlrlytaGd5Tj+QIZvErPhj+mMfAZ+N1098F2iGd4+uMiYrZDfgvHQbs1moQpfzi3p+FvqbX1VGDGiHSWzdR/KuJ/LdAjbJ35ocNOCzUYUjz9B082I/XuKTEQS0aNiFhcFmltrr/GR0BRH32N/ZxFlbRlB+WXj/lhtF6c+MIYC2g6hSdI2RZccw7Cwrb1T12myxnwhW9Vi38boe3NivQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat,  5 Dec 2026 15:43:54 +0800 Ziheng Wei <zihengw03@163.com> wrote:

> dmirror_fops_release() iterates mdevice->devmem_chunks[0..devmem_count-1]
> and calls dmirror_device_evict_chunk() without holding
> mdevice->devmem_lock. A concurrent HMM_DMIRROR_RELEASE ioctl calling
> dmirror_device_remove_chunks() under devmem_lock can free each chunk and
> the devmem_chunks array while dmirror_fops_release() is walking them,
> causing a use-after-free.
> 
> Protect the devmem_chunks walk in dmirror_fops_release() with
> mdevice->devmem_lock, matching dmirror_device_remove_chunks().
> 
> Found by LLM-assisted static analysis.

lgtm, thanks.

> Compile-tested on x86_64.

That's a bit concerning.  Please find a way to runtime test things. 
Your LLM might already be able to do this in its own sandbox.


