Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AB448606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 05:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDqtzjBW
Received: by kanga.kvack.org (Postfix)
	id BF0836B05B1; Sun, 13 Dec 2026 00:17:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B7A366B05B2; Sun, 13 Dec 2026 00:17:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A41426B05B3; Sun, 13 Dec 2026 00:17:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 804A96B05B1
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 00:17:16 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 1890C1A0A65
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 05:17:16 +0000 (UTC)
X-FDA: 85537801272.23.75B7BDD
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	by imf11.hostedemail.com (Postfix) with ESMTP id 2B29C40002
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 05:17:14 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XDqtzjBW;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of arch0.zheng@gmail.com designates 74.125.227.134 as permitted sender) smtp.mailfrom=arch0.zheng@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797139034;
	b=MIOWLqwCJztLUGqIPxTxmdcgUa6pFaL0/n4oMV/LsozMasG+Zvqpl0MeFEtuPMA6WQRASb
	nLkkkagwa69pDrb+pFPu+f66Hrwz4opm4YQP+ZKQ1BGS/zVN65WrWhKsajkBnq3c0ouAbK
	AwxeP2SVah8oSaOQ3ayI6jb8KmEpsYc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797139034;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/QZAixaQ13zsQBvAXiQ1aO+ZUwZcJngxCBCQhhf3VbU=;
	b=ltU9Kz2CGfasWOPm8ic30XDi/lCZnDHf6DRumz+/S71ixyaXF/bDlvrawFHtboguRj65xF
	3q0qW2W/Do659I53cBMCuNMqj0bD4KpTZDG+9WpOpecFW50GKYNscuHACDE+EutZTBgRYl
	8BIni238fx9jb/Daa3hQ2Z7pEI0us/s=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XDqtzjBW;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of arch0.zheng@gmail.com designates 74.125.227.134 as permitted sender) smtp.mailfrom=arch0.zheng@gmail.com
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f0a42f6d3aso10258565ad.0
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 21:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797139033; x=1797743833; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :subject:user-agent:mime-version:date:message-id:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/QZAixaQ13zsQBvAXiQ1aO+ZUwZcJngxCBCQhhf3VbU=;
        b=XDqtzjBWwVgpI9zLac0h3/WZFFxH62wKHWcJj5T0BAupOkme3tDrO7CIwXK2CLVlUF
         Bop6wmatxZqrSUk9nJvyr7NPG2Vmfk/EVOea0fglqPCQi44GNNr1zf4I+x3xkOIyJ1dI
         b2Er17ikKeawYr7Yk3dZ/DJdz6HlV9JGv1RPodScVOa3DO1QaLw8ZslXFLrkvKKWZglL
         DXCm6zRw03TK9UgIxqHkZTia6KJyU1pHsxz1+xX2uPr6Tgb3EJ9w5fh2EBP/6HgH2een
         aZpAFC5NIYZqYGDPTUlH0qBsZZfkkfZPCTNa3i+iYSGLR7oQrpr+mZ0OexaY6HgmW2Mm
         PQIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797139033; x=1797743833;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :subject:user-agent:mime-version:date:message-id:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/QZAixaQ13zsQBvAXiQ1aO+ZUwZcJngxCBCQhhf3VbU=;
        b=UlmwW1V3kexD11Z1xBwQtMzRC9QPTcSsSZ2j/F+kbYI/IFcV1wVsGejx7fBgqC/STU
         IkS0ugimFKxVPnoKS0iMTPalVLu3zGWGTRW8178fC00hJHq02f6wspnvMVVEYgdX7xat
         W+4Itys6QA39JOHcMD8CGAXXbgzvzol8mkjArPKsyXo84HS8GaYBewf5M/lUnciu6awx
         F+pWnJEM2XTcnTfytObRERKOQvOq8M3yP7NEkb5WH57AyjC98wcFUgZ/IFCcS9SO0EVd
         NvJYZWQkAe7jIy3N5tp9QsOXBTQzx8chTHmXn6ERgIYH5WVhQfw4Y+XHA1uE25c9WNeZ
         f1jQ==
X-Forwarded-Encrypted: i=1; AL+hErHQ2DNIbeqaDcWrTiIBMIhOmpdxZ7bG+1GEx3WoNpz5B1+Y3u2Va1qn9VJc/ZLd+ED4ZwvaxuTGrQ==@kvack.org
X-Gm-Message-State: AB4q+uHYWNbETJlJTCjT5S3lA6O1kUGw6rBEwEDfQtFC0BSfPePHDZgZ
	KpDoNtMkaNutNvZFkIVCqNZjGf9n5Z031JfiHWEj//hwMjOTvYDsvEFJ
X-Gm-Gg: AZFdTZd9FK6i26cSoBRiamrKdGfashhMWRcSgZzBVbCsA2ONArct2T/n8tD9mLlQWA2
	SU6TUCg5TXyK37mSSZGukOZ+1P2uBFWqXHcBDlJyZF9PorlaDN3fXDEAZrZB9ramK5FRZLgaldX
	p11FCmmeJUjRbUpWY1S0jCrfyJj2NWRiP3E62XDLjIPdKpFQZ9nZPqeeTa4AMNxRZT//n4KRz8L
	g/OY8OgHyeyrWwWM5AfpFxxp9VaOLQjELZYL1jt47FPbGGF5JW4nAwI4PwuTECpejIZtJuktQEZ
	6qgv+sxk3aajx+VRJotju6TfJXpzYcM/frp/58iLD8N/M4ndXTd+7htdOqsUWy8XZcWpBvwbLyt
	P5pujZkqTSHVt1KSm800QiMtIcNLWKM+7deVKPw7QJSk/kmReX5q6v56xBCSGyez/BwgVWxVu7a
	YC4TrJTSPKnV7ZIdS5DrmqU2GsMuvxRKWrcnjhJR59A6peX3iRGOmFfKlQKEwyKIpKIdmZFq19Q
	BJlilxI9PaFVunO3HkoOyMGOnkAYcpK3CZKY6vAhnETwXa7RyO4UmH0anl/Cx5e/LHl+KtoIC8l
	tx873BiZQFr8J7raWMcESxkYt0WjSwNG4D7wtniq25DdOvhEvA==
X-Received: by 2002:a17:90b:54d0:b0:3b5:5c8a:985e with SMTP id 98e67ed59e1d1-3b8e07529b4mr2662108a91.63.1797139032827;
        Sat, 12 Dec 2026 21:17:12 -0800 (PST)
Received: from [10.5.66.199] ([139.177.225.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b910d6c7sm5759737a91.0.2026.12.12.21.17.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 21:17:11 -0800 (PST)
From: Qi Zheng <arch0.zheng@gmail.com>
X-Google-Original-From: Qi Zheng <qi.zheng@linux.dev>
Message-ID: <10f4fc7f-4a04-4ade-ad9d-d1d73fc2af48@linux.dev>
Date: Sun, 13 Dec 2026 13:17:02 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 5/7] mm/hugetlb_vmemmap: add hooks for live kernel page
 table replacements
To: Heiko Carstens <hca@linux.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: Luiz Capitulino <luizcap@redhat.com>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Arnd Bergmann <arnd@arndb.de>, kasan-dev@googlegroups.com,
 linux-mm@kvack.org, linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <20261210115613.2684136-6-hca@linux.ibm.com>
In-Reply-To: <20261210115613.2684136-6-hca@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 2B29C40002
X-Stat-Signature: cgzxacp4fapfkt38h4so8j8g9bmh16h4
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797139034-992619
X-HE-Meta: U2FsdGVkX181NvHTqmsdArW+1M/NMU6dSGw8v8GeClTdy9sKQ1IVR1bGS4vucM1h2dxUplU1ptZOoLsiOhKbfRl1qcwZHVFpnGABJow/bvTFzuBv9QVvHOpiX0aCHC1qvyfP4XUvCYzDfrRp+sJ35GgM2KApI5gxq8Xwdl+rIh4gDiv/r6YqwFSnsIqLr+Qjy23SXUkV5FY5Pv8qiTjKYOi2MhXQMUiVtYWsZUtuVShrUqLyTPpQyDCVtJFFHrlnoD9pLtCR07dm+t1U4rUYCR7eaCNiAqE3m3v4ypRgO9+JdYml7HD4Kspum7pFHh5bBtmEvidxxGoZ6f9tevBg4IbxLXxTRSvO64ncn56/1Gi1r1QWHERIm1f1/PWeL4tZ6Nd6Y7wyvhZwlvMqLw/fcYgzYTauLAvshxOsWQkPzqIts5p16UTikatUAfGk0WHIyrgqBW7Y1KVxz2MR8nF30EmrC4fKAbjA4ufriWekezs83anSEy/pwovSRMs2q8/u0Cu7EBR5h646Mg96rkop0Gm6isAAl8452RNTmD67hHr6NDOwcgKVHBKwZaEWx5olNsDBgLo+lLpOs2zZD8BeXD7FgicU+qbbaw892kyrfmeaarnndFVOT7waQgGykAL+HNMIXhTK1mjZhoKUg1PW3eR2UQYhXqoHtC/T2PSL+XgYqJbLrTKkGWz1HiOWlWBXHWiipTHiIeVtLWTHjOn4oM1IokAqufrRBDY9x05SV0WPj2E+7C9BeEdwY/lbT6RKuWdhJp41cTEZY6yN+HAbCCG8pq/WELk6k5PFtOmPLSIVx+xnWX/YRcofsJFvSWZBHSzL4tTx7hlRDsDooB7pL0a05TgRy6WXvQyKDDKmRLSHy38AWT5bMfkJF+NH4SL7srR2GyVPp6FJYIcOoVdZAEMlzvmAKjIhK6qMzCHeGv0jx30GfzZH44ShnOfBJuQvNnnPKtk8c0fxF8cYc91
 kXzGxvQY
 DtdgBxwaHF0l5m5gQNCsHZRvf/xh7YATd5Hzn9JoVchdk6zE29iv7cipOwzjf8MJd5LNGg3lTQwdgJXg+nVygYyKFiMsxPqzRX3eLpvPzKlDFtxG9wUuzqYtrX9NHQWnlVsZ85DhXLeuvUCbpIfMF4Wr+6YqSaFGAppuECZO8Sx4vaR9imNIhi2GdlmVfiilK7yIVcEUP4qezogqU84tJoNkT82FPEtGE99n68JeUwSmV9RBludSM/WETm+ON5vYpcCb8dncDdqcUzbptdwuUnhMhu/IElvVBeLOePKlMGksYlJMxaysAohodZ7AkxHZApOR5dSqwIWsAzu/5XvH4ZFlWZjuvPM78qdNhm1C8M+HCseRarFEeb7I/kOHkBIEOXKG8asMBqOufM33PoAOP0q26H2+MxIgE1eejafdjJX7GYpodEhrTk7N3dbh8PZssfOOffzksC+T30WvVkl2iksYCAOqsP8XdQTJl5OgwfxlPs3l/AAy8unlxRvFmcOZ9tlvLGAm82hddBITFSvO4omXXnfhtjGKHw7W7s8mBCER4OfhIm8nHunf2Y4jfbW+ydLkz8lTVlf5C8XSDAVXBFQlH2C/KETZx22q/QVwhWy6lt8+2OKf2R5SKD6uXYwagE6oUR/EuRygJzl7sHmUT85eMVPiCN3+uGAJYYeLDT0U6V3JpTv/WTq4lOpdFKwZ72KQKbxcgW4VksjeHUR1I6f8khyJYJJY4vag/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/10/26 7:56 PM, Heiko Carstens wrote:
> The HVO code replaces live kernel (init_mm) page table entries when
> splitting huge PMDs or remapping/restoring vmemmap PTEs.
> 
> Currently this is done via pmd_populate_kernel() and set_pte_at().
> However, architectures that do not permit direct valid-to-valid page table
> entry transitions need to perform the replacements differently, e.g. by
> using special instructions.
> 
> Introduce overridable vmemmap_update_pmd() and vmemmap_update_pte()
> helpers for this purpose. The default implementations preserve existing
> behaviour.
> 
> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
> ---
>   mm/hugetlb_vmemmap.c | 34 ++++++++++++++++++++++++++++++----
>   1 file changed, 30 insertions(+), 4 deletions(-)
> 

LGTM, and there is no functional change at this point, so:

Acked-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi


