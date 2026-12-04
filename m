Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DABCD606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 09:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NeovvTXj
Received: by kanga.kvack.org (Postfix)
	id E17696B05B3; Fri,  4 Dec 2026 04:27:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DEE336B05B7; Fri,  4 Dec 2026 04:27:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D04206B05B8; Fri,  4 Dec 2026 04:27:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id A25376B05B3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:27:37 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 92553C02E1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:27:35 +0000 (UTC)
X-FDA: 85505772870.05.642D473
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	by imf25.hostedemail.com (Postfix) with ESMTP id A1630A000B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:27:33 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=NeovvTXj;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.53 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796376453;
	b=TF2pcRb0e6dMr6dM6gSFd/GGnXqLlhiBeUlNxQlaBbxV3NpU8UVS9c14eHiwmTwnzhhp0C
	ksiLd2YkB9zHWM7kyhl+PDfhckfyMgkc72r19QmlPP5OfxXQpYHbBV+1ebKYREXI/ocJ+4
	YWoupUFX3VqvbEv69AK2J2OTLckn56Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796376453;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nFYny9MRAH4HfiQD/WROS52UMf1V1cL3FqVrykx/F+0=;
	b=j2JsxUmHalK/dMR0CG0kXwF1ax8qeWILZryVVsv8jyjF9r3NZPB4EznWdhhB5QieixvV5Y
	7KJGVA0Pg54n5eUhb3oYRb4SGwMQPATSpBGf70SNqvItLan9QsC1nzWUMVvqOp7tnoSQNa
	LOTNaMd/nPsIRcYTczPD3+gJyBZNOyo=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=NeovvTXj;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.53 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso1239654f8f.1
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 01:27:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796376452; x=1796981252; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nFYny9MRAH4HfiQD/WROS52UMf1V1cL3FqVrykx/F+0=;
        b=NeovvTXjQ/8Q00LQkxy63HJSYcm/X/TmRPgsVm6BY1HGWO7pFcCuYjE3iNeLZHKeGo
         oLz77YtoYaI1BgaQ9E1VQW682RKn4zAHglOSFHttTP1eP4bSkqYuPFZ5z17c7MJQHAnK
         eJo1OhtfrrU/FZxn72hQOecF2C8n6Vmo3o3alExh8Ri8fxx3SQ0yed6wfPB75JtG5/Vn
         qypX/cadJafu+P5mB2VoEm1ZLC1DwZaLlBv5vAHdJcIJGxOKsni7koNIy48WDJsOaEP/
         NfHcXh3Ty3GbguUhrUwLosdz/Z2SRmyKbpUq0lHoJgoABJO1sQPN49SqPqFOZA0ExZcl
         EY3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376452; x=1796981252;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nFYny9MRAH4HfiQD/WROS52UMf1V1cL3FqVrykx/F+0=;
        b=QA1dxHx8JHdmTU5oXW39jvqmZamCsunnEEwgGCQgimjCaEEPrL/ei9is2IMtJQrM8s
         O4jE+jPVo20c8wYS1TQSHAbq+j7pE9Yg5Ir6OZu9csERFtzBxr2mgRu3z8u98u8qoRXP
         RJKc2AdmFFLaU8ywAg+NtZ4w5rIMl15f1umFcvUdoetPzldPrsiiZZZI4VntWtJqJqdf
         /AFiE0yPAfQDkllOuQ5euEqi5HnkNYvVqKEle0z21MFkaSQ6SisAw922zFqbzQKYUM9P
         pUdp0Ebr3sAaKc9y8Ls2F0aE64dqaPULiIXrMUPwT0hkzqbO4M1npzb7IHQGCFAqR31/
         3WMw==
X-Forwarded-Encrypted: i=1; AL+hErEoxilOfXCk5XW0UyYOlBtkbViHsH4cIRKjSfJgTW3msXwisHaXfdFRZgIT2f6dTigkylif0afenQ==@kvack.org
X-Gm-Message-State: APuU4Z94K8eOavwafeqmX8A6sm0OmCaAVsuEXaXjBzPi8THq+zHjE8mZ
	5Fn2LFEQ+S9J2yeC6bvoeDxZIbjzkVIKGsMewkQw6m3GY8SqFzbHMVku
X-Gm-Gg: AZFdTZe30khwqAfgZ+yzqeNGQy+Np2AkdC5a/XPtcsAaZhPOI1jTmqsnWoMk3KWeEOQ
	RdhUUZzdE8pQBE562x8H/GPk0Fxv6Hvl69+8GHkugi5YZFA+yXgdKHqxIhViDkj+lEJZMd2kt5o
	cSrBztWjOvGH8aWtSSlmhrDX/JO9qolGJvSP3h8POkwHf+V2SdlTebG08Jrbuf3Jegug4NBIXcV
	gPA0UVTP2+JxnpFAAsYy7Qcl+w8LpfCv1d6sN5jnAUjQLUzidtN9oF13tTv+niwl/Yq8t8YDdXF
	T0OzzEvPrhn1iFMbprNv+ChHqf62TgD7lK9R+FqI3MHx0JBFYY5ygeaYhdbPR24wioCXCaWtqrK
	WiVg1vXKeBKLiDjJ/Ctn+od8QrsrzEwzQORRTv5fKp8VREmrUTp7NftLf2SuiBrNAat3Pm5zEeF
	4RKizmJu8P5QtGB3cKOD91fQ5xCmWjO85Y/IdC5obZSy6j3kNgzgxVaK9nZsl+/0YPzHZQJDDwf
	R7kjOC85dzORRZEJwvAuz294AZ4x4YTfeXPY2KrE6cHfpnY5d203bYYLp9fYFyDzO3Fb3R8lHGE
	Pek5BdNxgrwq3OPOEUxp+ZHtZqseEirprQl47eO6s68oHGdDRovFNBGayKm4JhhNP2Hs22U42mH
	t3w==
X-Received: by 2002:a5d:6602:0:b0:4a9:9a59:c7a6 with SMTP id ffacd0b85a97d-4d1eac5a93emr2374062f8f.16.1796376452106;
        Fri, 04 Dec 2026 01:27:32 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm4197164f8f.15.2026.12.04.01.27.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 01:27:31 -0800 (PST)
Message-ID: <e9d8b6fa-0940-4abf-b81d-b649dfa65706@gmail.com>
Date: Fri, 4 Dec 2026 10:27:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/4] userfaultfd: write-lock the VMA before clearing
 its uffd state
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>
Cc: Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>
References: <20261203-fixes-uffd-sashiko-v2-0-308ce557a7b6@kernel.org>
 <20261203-fixes-uffd-sashiko-v2-1-308ce557a7b6@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-fixes-uffd-sashiko-v2-1-308ce557a7b6@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: y36u1jeu13sjcbajppt7zn13ht1rm4cp
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: A1630A000B
X-Rspamd-Server: rspam07
X-HE-Tag: 1796376453-143926
X-HE-Meta: U2FsdGVkX19GTyqysYu0aud1uYUKHiUq+5pG0M9sZYRQVvuQCFwFxKVGrNenKlGl8062GO+WBujJ/zUEv3/IUj5YYKtvMT4WwHDZlVNGlN2WB5GhvQ5nqsHAS3NuUZWnLXrYlAFbSHW3EbHhhNP/bbTn+RiQcdkqaJTUQYmDWJY4koObg0vGRdhP6yDM3bpppUj9DxYQOei088qhjSZbOJB0W3jNIgQQ108lpTIHaMIhF1kUG/i29QQKh5jyNVBprK5J3PzwEqqVfVUzGmYPCyH6kafPybeBvZjfGc3c3IeTWoJ2g13CfL2zR4yZC0UoVhjJMXwRFywXPu9sRR6pHhbWPFj5suocsvt5WdH9+qEaLZaTm047Mfy+T1y7STWDKdU8UUQcgJtxvxVlVKsDQbBPBcQDPFCjgxN1JI47pgb3eqx/VpM/0F1TZcgQnQXzlZaH4fW+wRUVfJVtJtG4E+LAFtEylZAKv8BARe6lnZzsSfHrnctsOuQi2v/N2VHtmEcZUe/Z6/yjrhvC2NepzmPek+Qcv6i1FsWZZy7LDWdx1BTPHNExeVdL777nLBD6buIKf3wsuPbZFOhSI3QLAJiDqPRsxfK/fTjV29ZpxgQz2QninfYjYHzegVM1CVnAwPtZQMd/SdcHVof5X4UVg+Lj9OzcBGmK/VgAyz2FIYxP2dFqODHbfLdLMSEZFlRb1j68yOCDmxXDio/g2w2uCeiwYjnCWY1uGgOG+Pp3dT65hSkuirNBkmtAkufMwZeQpymhXP5STvcLRkpt+E7ePezhAkUbMw0fYKDuEeJ4D9EouSyMa2FbziVfdB5lK/JF/lBUAWh5DR+wlxYXOC1pPLNL7gF+Tqx+8J0RIMueaAQzuv3Pfd5OzbZnSrlsR3geVIzrN5cn41V2qcdUVATDaJzcu4d4rP07ztdHqO56SbXqS887PeJJGc1l80JF6Yw6xbbofpgj9AJLq2BFm3R
 zFvxsChR
 mjzcvBFidVMh+9g6i7B+FHkdZXkELPkWHkx4c1YpnEJB4IYORVULwhQWRg4QmmuiGe6cQFtwBmfgRvRFREe9/LB80V2VW4IU1JeOxMa5CJoGw91tPsPy4Lenb6EeK+u6PKKzzoqf7ylt8qyIMU5SuEDKaUhu6phK78x+2XyVEZmtE/By1NOKS576cDjHO59kcfXnRecBdq7ls2/fSuTDfp/lw4fX8FqheV+sGpHspK4arMiNjg7f64vl1JAeMqF68ARJBiI+y9TelybVunKn+DcJU3lzFVeL4hBoR+PIgHisQwsnwu4HxqO3bIceT8q9mDG08KrOqoY8ATpPbZEmsfCgXdcua8QoMhuA9n/s9gjXWUjOun5EnuvYsl7zvRrVkL55Vev4IIU5G2m9iTrQ+3rWPElsV90ighRk0oi25x9mONVPWbBH+X/n/23c3uSXRlrzwVBsuZqQ1CWe0me4onSSVIbFXkXt8DKnAO5oDCLHAHkMQTfE8F23JpWdA9Oz6K2n990yJ84ZRPDo0meFW46iHqcwsZUJ6K/YWoHryrID4OF/0c0YB1n9JvwS7HplfhhsWuhOGf0TpoGxn2lQQQl4GDQjxs9zrKkrwCrvQlSSV7F9JcXSTKR2/AaqzJECTIJIK5zsEotevgNOskIBmJERhHxlXw+oIBHVa7vp06oFridTBA8iZZexn2RGDzILNAP57LwzvPil/BziVOvTziGLtjaJ9V5NP5FZrX/1Ocof2gxVvB/iJWNK5HTIoR2ueYYZ1vPShaEXIZ23l9URSQeodNi8W5sn3UDq6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 6:15 PM, Mike Rapoport (Microsoft) wrote:
> UFFDIO_COPY and other uffd operations run under the per-VMA lock. They
> check that the VMA is registered with a userfaultfd, but not that it is
> registered with the userfaultfd that issued the operation.
> 
> When a userfaultfd is closed, userfaultfd_release_all() clears the uffd
> state of its VMAs without write-locking them. Another userfaultfd of the
> same mm can then install a write-protected PTE in a part of the VMA that
> userfaultfd_clear_ptes() has already walked. The PTE keeps its uffd bit
> after the VMA is unregistered, and a later write fault makes it writable
> with the uffd bit still set.
> 
>   close(uffd1)                        UFFDIO_COPY(uffd2, MODE_WP)
> 
>   userfaultfd_release_all()
>     mmap_write_lock()
>     userfaultfd_clear_vma()
>       userfaultfd_clear_ptes()
>         change_protection()
>           // walks past addr
>                                       lock_vma_under_rcu()
>                                       validate_dst_vma()
>                                       // installs PTE with the uffd bit
>                                       // at addr
>                                       vma_end_read()
>       userfaultfd_reset_ctx()
>         vma_start_write()
>     mmap_write_unlock()
> 
>   write fault at addr
>     do_wp_page()
>       // the PTE becomes writable with the uffd bit set
> 
> UFFDIO_UNREGISTER is not affected since
> commit 35f7ecd55ce7 ("mm/userfaultfd: write-lock the VMA before waking
> waiters when unregistering").
> 
> Write-lock the VMA in userfaultfd_clear_ptes() before walking it.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-5cddfd13-146a-47fc-97f8-feca4b2339b4
> Fixes: c88033efe9a3 ("mm/userfaultfd: reset ptes when close() for wr-protected ones")
> Reviewed-by: Suren Baghdasaryan <surenb@google.com>
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

