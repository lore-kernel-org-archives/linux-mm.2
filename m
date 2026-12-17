Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ABB97606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 18:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ZUF3cUlf
Received: by kanga.kvack.org (Postfix)
	id 7D7256B05C7; Thu, 17 Dec 2026 13:22:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7AE126B05C9; Thu, 17 Dec 2026 13:22:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 69C8E6B05CA; Thu, 17 Dec 2026 13:22:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 084736B05C7
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:22:24 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8F4AF403A2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:22:23 +0000 (UTC)
X-FDA: 85554294966.25.D7AAD27
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	by imf23.hostedemail.com (Postfix) with ESMTP id 94892140012
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:22:21 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=ZUF3cUlf;
	dmarc=none;
	spf=pass (imf23.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.180 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797531741;
	b=boXT02zeWHRtPIaTCrAPiIX3O4cyjBTeBqOJzJP4kzJSptu5h6W5xt89NQbnmgy+1u8H8d
	S0XQSEzg1N1Rc4NDOQjKtpZCYrzZvXZ/RkRoLDWc5x5/Urw/Xnq6ReA3Jk7/MHd7vaarq1
	Z1X7pEW5IzddR7zx/yAVp6AHcXRKhc8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797531741;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eoHMYUqWr6wE0s8kmxViiIJ5g4Lze2Bch4E9Z7fbBnM=;
	b=8NVMQXfafRrJ7gDIOCguVqQ606v3638FGbhYdm6fRINrt/tfmWxFN71k+lOObOq94aj8jl
	Z910RoOyG7ZtHuWP5mR6+IsJ5kUeLY7xdyzz0GJIve17hxuKoXcrOWOpfzF5K7XmTSeMUN
	RsL5f2jAJNk86I8daMHG/mfftaIKrU0=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=ZUF3cUlf;
	dmarc=none;
	spf=pass (imf23.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.180 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-93f2f2edb19so98050085a.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:22:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797531741; x=1798136541; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eoHMYUqWr6wE0s8kmxViiIJ5g4Lze2Bch4E9Z7fbBnM=;
        b=ZUF3cUlffgy/8oBsRUAGZL4hh7Y37bVNugOZycvbdx3Y5edtEHwgNQN9l+cF0isSTW
         ypy2fhh+g6jVLtgOQGrFrrmSJEA2o0x18rK1diIPFdLHfHMlw3Ph9WzvEc3YWoggbjX/
         pvw+5tlmgOATiUmCZabS69S+y3kyx/aQzG0kqD74IpJKfnPcYcH6LQn09KgdcOL3iNwN
         N8e7a2CDn8O844sGgDMPkVrTgcbg7o+te9MmAi8NhbX5G7RybwEfT7xMWLM/GhmxynQD
         Y7Jx77Lte1UBRhkEEsKwPcGirHX0gyP9y0Y08+DqucOBcM39dySQFH+KB6Uk3KxtwEeS
         Ts4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531741; x=1798136541;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eoHMYUqWr6wE0s8kmxViiIJ5g4Lze2Bch4E9Z7fbBnM=;
        b=lRWfk0Z+9JsyxqCoXVrLPg6mStyW7I+JJ0uj6F050vLpyGXI3O1wTlduWBaPYiEa9G
         hswNqS2X0MNplokcaPSUsCIBfNID5pet2QTHPjnI84CAaYCD+fl2j7F1xQEMbe5smz0S
         fOvDSQylk6A6CFoft//UyfS6qgRTS9VTIJAu7pIq+EQVhGHI5K3DHvXUpuGfNKO43AQg
         D0RVCjBtpBGz71xK2GQFtX1i15kdl3+92+E8BTcGg4slgW3Y5eiR6tnSSdZ2dIHTtezt
         GHj7pJd5rFEg0z7ysvapwNUja6Asjn3z47633ljQawRC1SaUdMEEIPgIg/MT655DAeM2
         FD7Q==
X-Forwarded-Encrypted: i=1; AL+hErH2Xf5QgGrEOtpqlGiH00Be5TLme5+4YvQ7QJoKmSzm5y8FyiWwaHGl8mK86tTZTzpbiwdZQaE+CQ==@kvack.org
X-Gm-Message-State: AB4q+uFkTm8n7ilu60ZG8t/0XfEXgVpvGvcgbHiOnFfqOwNwp1W0aOkq
	DYz3P4uoL0NItOjBA9kIdiC+CLBqrwqmh5di0LZH3tIAkDkKfftckxt3LT8JnS/hdgM=
X-Gm-Gg: AZFdTZc4VTL/XDh+GtpQ5wneUbJiriRfHmgk2cVzgvtb2plwi88Omb7GzSZ/QvNujTP
	XbvcRlYHvteOF7088QcvOkozmgMPzHjhLYkTWSfcna79qSPc9a5+yZYy17gSRg3o6tlyTZ53LUX
	O6VnkUktrHLK4QfYYOSNLbmRrncMDDep+66QdmMnYuqdFjEa4vI/I0PYY94yBGbQdjpDzQ8EqUe
	GK90GvuFbOwOSZQ1O2EKzndswTGE/6Qi9y+sE32zL5wPGo12DxjDKIZwrIpJrWcCglV5uo0H7Yv
	PcTWTQcwG738lVMTF+JXBq8rNIKDwFhjwLX3/K3CKpDYtS3X8R0N64hzNkpSLyrVrBPCXqIHfF7
	EjNq8J0/QsmSDM2WoYMjOIIcD6Gaka4kQ2TfHBqaS2HPTXJr+LXIOh0WjXH6/xeZ0jDXs1m2m72
	p14q5+FSPm92BmzrhXjd+eRa3twHog9KhNpjWrthhqKUqRKLtxEHXX8+6Ot7tN4cgrfiFQGu9Y1
	3OR+4LF26jXjfekMpTzUscg8C+qfhTVh6+sPqWhnNoNL1QgSIka94Cjj2CPDdrJiMFLiYVdX8N3
	OJyEIJOG7CnpHlWr4yW8vZd8vvxMLPWh2amt09HWKo0Z8xqjQDi5cINYlXPiM+XxUbIb9yf3ioY
	QWHCWIKnIa1MBrbAeOIG3OK16gaTaurCkNRlKBMYI470Uxdzn
X-Received: by 2002:a05:620a:a181:20b0:94a:7c60:961a with SMTP id af79cd13be357-94f11d04eb0mr338291085a.17.1797531740685;
        Thu, 17 Dec 2026 10:22:20 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94e49f3b6b3sm314349585a.6.2026.12.17.10.22.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:22:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] mm/mmap: reset page offsets of MADV_WIPEONFORK VMAs on
 fork
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Gregory Price <gourry@gourry.net>, linux-mm@kvack.org, 
 Manas <manas@hacktron.ai>, stable@vger.kernel.org
In-Reply-To: <20261216-fix-dup-mmap-pgoff-v1-1-3d7c14aa1340@kernel.org>
References: <20261216-fix-dup-mmap-pgoff-v1-1-3d7c14aa1340@kernel.org>
Date: Thu, 17 Dec 2026 13:22:19 -0500
Message-Id: <179753173962.2329398.5797303452277620708.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 94892140012
X-Stat-Signature: g5yndekou1xd15zfzhd1e33jy1mg3t79
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797531741-871196
X-HE-Meta: U2FsdGVkX19Z9fLTJ1XimUuw1CUaQwATM/Py6BzHEPYaPW8178eXejcbryfBegXfwP4Yxawq5hDc7uORfy6SAyuR8OvwVdBHljphJPGCm0WfMhwR7MjaD3pwGSWp1uY+0Dc+ZYMI1AQARrbNQ9i9o0cNtne+K+RlP+V97Bl0167r497TvbblMkrrU+jB3EcRdtvCbF59YT0d76qF+/BIPivJph/QTpDUMejD6HqfO8LIr1MaNN3JaU19OqptLjGWtp+hia2jTX/LGw5AxmDqIRzoobSmb7TA1jF+2D/po0Vt1iy2fxtZ83+BFeOb4leiYm44AEE1VXlV1HhxqBRN1LVcxqQ6XEUm2AFPkd+lxhdPM2wBX5lSgwXH2A5lB7cZkJWA7ET3dC8bGFE7jlV1tR1ngbxDCn4f/ELKrvOsEfXp5dzpGuiJda+sU9HhcryuXrf7n0x1qutb3oFM9QCHqsDGCXu3CPxxEVAKZJSBFkUHQEyngcx6OC12wg3gRxQq6DwT1iX7pIT2yKDMud9Uf87RkAjktkKRfpF6ktrhJv0jQer9GZ6gwgyKISvb+SamIhwKa2dfeiT+H11fR12ZI2y9ANQh2R/gBLBTuw7iPYM+fHjv5Zni+ReL3XrmV3cI+ZcAJ0SWEEKC1E+svzngL06hjAkLjCo91os6MPfU84b2tiI7eSxV5+hFl/TTzYwRrDyClDJFCBwORfnVqbDlQ6jPJmFQIOn/OgTi9Jb1Q95ILkArBi0Lm7tklJrahdKyaTXJpYfm2digyNOXIDTrcIJeivTTNgdRxhHvohn4yowoHPY6rBrZZxiqwYrHibCvF9Dt9Mp4JBCJHD9z1iEwxNjGZJdNXCzrJuqWFeCqe3qxbXY63UHrrv0Fx5den6cpsQcdgza8RkjMjfLOjUz8iq1EAIBLm4CQ1vCzO0l5QL3c2UD9ahL1SlUqP7sqg11GI7Podn1LCExvqX6K0+p
 Zd2yezMe
 NIM0oJ2itgjlvq8Mjfi+oSW0EUZI6Bvf40I8Npy12Pgp2D4LvpeMi/N0VW1Ch+3PPRBmTbVYte611HSmED3J0Oo8gYdHsWGTLVVGWkeCP3xNUU8cla8+T7crAwMghjQHbl8toM2hSLWjeoIR5by3Ob0NLH9p0UYS6kxiwCKPh6YyxyU3R5XMymdvkKvts2WoPCuDq627FntDA/+h17beUaoXBv+O9Y2oJ8kdktHTbHE1zVeSTZBmUgDE6na9RXW6QzLngHe5CDy5H7HvweTRhf33c63ie0Ywn64ajlm/G3qyIR5acTKhIsaDyX+M0y1g24jh2p5yd27vsLOmWjdEXul7a02H9z+k+AGt7sQGdzJzBYuHmD55k9GROu4Il9wjJHJDggbp8VkJaZIYZSfzP9WauN/Yu3DJy1IPNH9lCA8UIV+LJcF4Kxvhjd/ZC6VNkalGs7JYitEzYZ9u3yaMYTAmMHY6vDfMIvsAxm09eBIp3NRjAnslW5CJfFR9LNPNIFK4NJx7MtPPft/RexIgSA02FIkjQQCSDWMuHUclwjTWFpMv2Zk3UcA1wj543qPBd2/FD
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 16:26 +0000, Lorenzo Stoakes (ARM) wrote:
> On fork, dup_mmap() clears the anon rmap of a MADV_WIPEONFORK VMA in the
> child, leaving it unfaulted, but retains the parent's page offsets.
> 
> If the parent VMA was faulted in and then mremap()'d, this violates the
> invariant that an unfaulted anonymous VMA has page offset equal to
> vma->vm_start >> PAGE_SHIFT, triggering the assert in assert_sane_pgoff()
> should the child VMA subsequently be split.
> 
> Reset the page offsets when clearing the anon rmap.
> 
> Fixes: 613562c29fa6 ("mm/vma: introduce and use vma_set_pgoff()")
> Reported-by: Manas <manas@hacktron.ai>
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  mm/mmap.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/mm/mmap.c b/mm/mmap.c
> index 7618e72766a5..0471c8d41b71 100644
> --- a/mm/mmap.c
> +++ b/mm/mmap.c
> @@ -1772,6 +1772,8 @@ __latent_entropy int dup_mmap(struct mm_struct *mm, struct mm_struct *oldmm)
>  			 * don't copy pages for the current vma.
>  			 */
>  			tmp->anon_vma = NULL;
> +			vma_set_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
> +			vma_set_anon_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);

tl;dr: sashiko just wants this instead

                        vma_set_anon_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
                        if (vma_is_anonymous(tmp) && !tmp->vm_file)
			        vma_set_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);

if that looks reasonable, feel free to add

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

