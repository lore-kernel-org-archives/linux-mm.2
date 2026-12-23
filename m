Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 81034606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 15:39:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JM1R4bZZ
Received: by kanga.kvack.org (Postfix)
	id 23C9E6B05B8; Wed, 23 Dec 2026 10:39:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1EDF66B05B9; Wed, 23 Dec 2026 10:39:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 103ED6B05BA; Wed, 23 Dec 2026 10:39:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E72A76B05B8
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 10:38:59 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 3D3D71C3CEB
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 15:38:58 +0000 (UTC)
X-FDA: 85575655956.17.EB821AC
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf27.hostedemail.com (Postfix) with ESMTP id D278F40003
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 15:38:50 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=JM1R4bZZ;
	spf=pass (imf27.hostedemail.com: domain of peterx@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=peterx@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798040331;
	b=4HETazLmFWNTKuAKnHbw6iW6da/a9M1acKbE4B/0fk0mJC2IH40eqiK1ModIaIoomcET2T
	vbzkhLiXoS0gumlbiURpwc3+KiDxOozpAMrCl8/TY1ikkuJvaF2QFYeIHmUZK5ep/blNbh
	vLJvhQIFVZWIfYzzF4hEEOZ/En68MWY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798040331;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HGe54ZgrgBSpCO2YFYFhaRu0n0bMFmn36aA1TwewIpg=;
	b=4Yt/hfWaEkLZzByjPL6ktI7OY5h3iK7qUMq5Pwxy8gf1V5wuGS7kSUFaQmiqxvGn+pb4BB
	JEU6NDx26X3rZXhNlGZd0QoqnOkE/Y6DpZPN5GD7tXaUHsKjDxixsAHeVgfHXLl+joYd6p
	1j/Am45GdstLRlnRxV9kPq9420ZnNBc=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=JM1R4bZZ;
	spf=pass (imf27.hostedemail.com: domain of peterx@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=peterx@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798040330;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=HGe54ZgrgBSpCO2YFYFhaRu0n0bMFmn36aA1TwewIpg=;
	b=JM1R4bZZ49HBsAw8d1iMAmTWyXnJ3pjvzgIjp6oV6HWwJwkKwk7nLShGkCk92b4gNwNUB7
	7rbo+byreuSitarVBFchlGSoZZUssiNNThcNN+1nTYjFwxRt6GkL7+1HY5Lsfv99ks1kJM
	XITTA05jhkBA51A9S0nZFHLB1jRRDDM=
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-614-oJ5q-ofIPD2BphplPItHBQ-1; Wed, 23 Dec 2026 15:38:48 +0000
X-MC-Unique: oJ5q-ofIPD2BphplPItHBQ-1
X-Mimecast-MFC-AGG-ID: oJ5q-ofIPD2BphplPItHBQ_1798040328
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-926551e1f83so9516466d6.1
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 07:38:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798040328; x=1798645128;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HGe54ZgrgBSpCO2YFYFhaRu0n0bMFmn36aA1TwewIpg=;
        b=woECe+S5MYoK8AaEe82RZN+ZiHsvZccWZILMDrJjSbx/w09lQTgEIeEgEpF60Ptq1R
         1wTSzCOUFKMqR+1/VlFdNWVirDYWGBIQIMaEgS03CXbgiOTO6SoQ123szwxHySxYOp+W
         dyMAXLMRv6Fs+sQxv4dTPgclFTD9pc1mn92SxrgjIwndRnM0oKfW+JDtPZSfqg0H5psU
         +TJkXmp9/48wv4SIq5fOHJYR1zp/e8T65lcMpyMo88xTIJ6Mdpz75mn4vR5iBJ3TPgdr
         Wzgpx3ADmgbHVFneKpg69SkvB88xbe3nTfrNAwqaduFhDkR8tSypIyiWLMhf4R223PpQ
         bgow==
X-Forwarded-Encrypted: i=1; AL+hErEl2aGPaP5b8eYl2DzrAn6zChhgJpC1sCWHRzJ7vvCuWlyd4o8sCYeO9ymNH1ugEb0e0JK1ra5nog==@kvack.org
X-Gm-Message-State: AB4q+uGMcRT7IB0l9rM46sikkhAws2y4cynAp+4zlNkrWn1SG7O6uZxy
	Sih+9zK9UhTgkMinnyXzbYAMG0cycKR8LmqVXDvHmdRJoDipgkK0up/q0z/lYqN4OGuqQJmHhI2
	lhs6XWz3G1gwivsUnl0e7Jsqz2AqJj450b5KJynOxz4WeWKNU+8ce
X-Gm-Gg: AZFdTZej4129uRWVTeAggvYKmdnhG3gxpBE6DfczMXinYk0Gc/jrbBMwZ96Fy8tE0N2
	+lmH/JgLgJuzoVKr5pmJITQPw7jM5Qys/pd1EnVANAK8laKJ3HWam1d3TUSd8s/Q0Higkd50jhn
	6cHwgvw/LhCgnJwPsZP/b5WH6fGT30mwI+Cv7s0e/9jUvolWPcCGpKTMpUTCq1ceQdF9wIsCTbk
	epr0ZDfWilpM6tJrsAuOKmvkgArta3gRJDb5lgQvy+nEhWf9VZsjf2hWj0PvVB3qDrzpfafC4+s
	ahh6H8j1TNLNGcnl0nTr9ClLIYQzH9yI+REpyW2/DOLOi7l0kf+xuPNZvmHC/X+eqY/zEwJEp7t
	GUPrci9tBzpTblw17GgZyU4KCHQ/gvU4ciJ53B5j5MkVMjGfA6Uu83i8=
X-Received: by 2002:a05:6214:230b:b0:924:963a:63d0 with SMTP id 6a1803df08f44-9249fe7e269mr112543336d6.54.1798040327686;
        Wed, 23 Dec 2026 07:38:47 -0800 (PST)
X-Received: by 2002:a05:6214:230b:b0:924:963a:63d0 with SMTP id 6a1803df08f44-9249fe7e269mr112542926d6.54.1798040327223;
        Wed, 23 Dec 2026 07:38:47 -0800 (PST)
Received: from localhost ([142.188.212.246])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924e16c51d5sm47566086d6.17.2026.12.23.07.38.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:38:46 -0800 (PST)
Date: Wed, 23 Dec 2026 10:38:45 -0500
From: Peter Xu <peterx@redhat.com>
To: Shawn Shao <shawnq1@163.com>
Cc: akpm@linux-foundation.org, rppt@kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH] mm/userfaultfd: wake copied pages after result copyout
 faults
Message-ID: <ayvrBXi4lOGTE7s7@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261207144353.4092886-1-shawnq1@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261207144353.4092886-1-shawnq1@163.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 2v3Z9pS8NH4N-fGUKftjpt-pudbUsexcQcF-F_JWrbQ_1798040328
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
X-Stat-Signature: 8x8ya5wsjyuj1r9hwgtjdft5mi663gby
X-Rspam-User:
X-Rspamd-Queue-Id: D278F40003
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798040330-355244
X-HE-Meta: U2FsdGVkX198tlV+B5j9jPt7rNf/KEVHL4Zx2Ew7gxd4X7Q0O5tPb3a3xfJqlt0GXq3w4yfbgvyFerfQsW9eyX2NbUEgatL3pyZOGmCkKpwLGm7okcPRP99guBX+jBf+M9gVlJJ5JeH0s6KtJq21l2eHxYGtBJPFWhMW3/a06ph126p0QNSJcERbi3U9WMez+nPgVBf97Xfj96SIgxyTsZHsz+KlcM+6SsXyQN5DWhdHTcjOtKMQr0s81iy6wnoX1KUOyAwY0BJr8JWexPu79Na4gka1L0nMw6Om1Qv/6kAjPin5WSTv2cZLZSk7TtfQqTLwj5GHQCDpcbOtU6N8bwSifBVSPk+zdx9huFiW5x8daM4S/ep8sy/jON4xEHwixgYkxukGlpoxbZfZOPcwjoDu4qjLljkA/J12XTv+V4onIvH2V34PtKtzxv73xpLexGoF8ZZLzc7oMpgwKABQT/Wy7SOLVELQYxS+VJ8Uv5PwM3lOoFGFfAGI573dann6NfImaRF7698JdoKPRCPM68l2CJ90Krsc3xMbobv9pMwd7Ar8SXsAYfJY2bCt+0oJmUTREsIZ253MQ7U6wzxz1nh4l0AVPSTNVMSV74WYS+qOSva5MNRx3CL0VmDTl4669Lc98pRrDypcblhzwfxmBUAq6uAcewj3Q4a2A4iLT+blYMxjwYglt9AHJhCMlU0Yh+cAtj0HmyxFUr8cQUSGQ4nthX0jx5aJR1fIGPKTcwIQ0v6mq4WPkDYIG/6hkxSRC3zJLYyERuPNOhw4GW+JXMPEfUA89CXnmCxqTwvnnH/wBBJnxO9O7mJAPhy2bfHwns7gJmTFmWOetlpyvG6F/NidDZDrP751UwuvvP8wtp+LztcseqHij5+eRJIFHJ3Yhq9fkNZdY0mgYUAit7il/kjAp+n0Al5T3LbMujUTmYWdGTARGsPUnAltokm0lCp44GFCimM5dBWG77QHFpB
 jDg1kRfT
 oyZ84LHa7Xq97fL0BSMN+Jlq9Zz5ATCOyDCICDDw2Mkg2SvF3ayvmoKYFAq9mWiQud7LCGFum6K/F5GZNMUw6hDhcimcgEnipudycZfUsA+Y+hi0wutnZZ1VROR5EksoUC1laUUds+xcKKivjBpsyyRNxQp85Agbo3YymDYYEY51ObOiAiJGScbDtw0qa5yFqYApoiivoKiS5TQR3oGQSBYY0Wy2OZ/A85MksQJhvW8d+Objku1xpxiHzIeavLiwk5BNRWonLVy8CgmD/aR3HAV+iflyW0kLFL1XiaelxcCkTPr7Mp8eyIu2CdX9/6/E6Jv1KPzXz2xqZL4jpK1IHQhnSdqTiZ5d7FBZq4Zpj156LgsjSsU9jTw0qIYm+rVMd4kdqJta5sLzDA4WLLv4jK9U/Wo9Oz+WeG74QEVgD8FeLnh5ZxK+qNpfGwA+G+sFy92rWwATHRvum9IlMxgpBRWhsez3tNekHDRmVivCBUOGXpjBwvdWoEY/kNfiJH3QCL9bfWpJo0LS/vsNQEA4LR95XyO1cSCV3e9A52cijt5y9EzNiMlDxOYHeb80EucGxxjDgZLS5ndA6/j3D49oOzK8rUyMQXVz7tWV0uXjiQHVmWCWqDw8NEuAjFyBEvH6W70vsV2j4S7G/34QYg2Shw+1Ro9GxwKPXaNCkrMBFaMRrC9I=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 02:43:53PM +0000, Shawn Shao wrote:
> Hello,

Hi Shawn,

> 
> userfaultfd_copy() installs pages before writing the byte count to the final
> copy field in struct uffdio_copy. If that put_user() fails, the function
> returns -EFAULT before reaching the default wake_userfault() call. The pages
> are visible in the destination, but a thread waiting for the missing-page
> fault remains blocked unless userspace issues a separate wake.
> 
> When the copyout fails after a positive result, wake the installed range
> unless UFFDIO_COPY_MODE_DONTWAKE was requested, then preserve the -EFAULT
> return.

Did you hit this in any reasonable workload?

Say, if the userspace unmapped or mprotect(RO) the vma that holds the input
buffer during UFFDIO_COPY, it's an userspace bug.  If it's an attacker but
didn't cause any harm to kernel or other processes, then imho there's no
point fixing either.

Thanks,

> 
> On two baseline QEMU boots, the faulting-result case returns -EFAULT, the page
> is resident with the copied byte, and the worker remains blocked for 500 ms
> until an explicit wake. With the patch, the same operation still returns
> -EFAULT but the worker wakes immediately. The valid-result case wakes
> immediately, while the DONTWAKE control remains blocked until explicitly
> woken. The patched harness's positive-case assertion expects the missing wake
> and therefore reports that condition as not observed.
> 
> The Gist contains the reproducer, initramfs builder, kernel configuration, and
> baseline/patched console output.
> 
> HEAD commit:    28a23309c8e40d651faf4cc3cc9b71458a11b987
> git tree:       e278a1c710c228a94d5da930ac0404597987c57e
> source version: Linux 7.4.0-rc5
> architecture:   x86-64
> compiler:       gcc 11.4.0, GNU ld 2.38
> QEMU:           QEMU emulator version 6.2.0
> 
> Gist: https://gist.github.com/shaos26/4d97732b3b67da399648a2aa8db4bc98
> PoC: https://gist.githubusercontent.com/shaos26/4d97732b3b67da399648a2aa8db4bc98/raw/3a588b315e986fd43bf58cfcd6754bc08cf4a827/poc.c
> Console output: https://gist.githubusercontent.com/shaos26/4d97732b3b67da399648a2aa8db4bc98/raw/b65cf39da0f900f80c032c46fb010430db8ad7c4/console-output.txt
> Kernel config: https://gist.githubusercontent.com/shaos26/4d97732b3b67da399648a2aa8db4bc98/raw/39b94c93dfe48facdbad39f513506d2df1040007/kernel-config.txt
> 
> Thanks,
> Shawn Shao
> 
> Fixes: 86039bd3b4e6 ("userfaultfd: add new syscall to provide memory externalization")
> Signed-off-by: Shawn Shao <shawnq1@163.com>
> ---
> mm/userfaultfd.c |    9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
> index 65f7399e79b65..fbfa5efc194de 100644
> --- a/mm/userfaultfd.c
> +++ b/mm/userfaultfd.c
> @@ -4140,8 +4140,15 @@ static int userfaultfd_copy(struct userfaultfd_ctx *ctx,
>  	} else {
>  		return -ESRCH;
>  	}
> -	if (unlikely(put_user(ret, &user_uffdio_copy->copy)))
> +	if (unlikely(put_user(ret, &user_uffdio_copy->copy))) {
> +		if (ret > 0 &&
> +		    !(uffdio_copy.mode & UFFDIO_COPY_MODE_DONTWAKE)) {
> +			range.start = uffdio_copy.dst;
> +			range.len = ret;
> +			wake_userfault(ctx, &range);
> +		}
>  		return -EFAULT;
> +	}
>  	if (ret < 0)
>  		goto out;
>  	VM_WARN_ON_ONCE(!ret);
> -- 
> 2.34.1
> 
> 

-- 
Peter Xu

