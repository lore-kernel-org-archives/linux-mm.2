Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 76230606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 05:02:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rLF56wEI
Received: by kanga.kvack.org (Postfix)
	id 2750A6B05B3; Sun, 29 Nov 2026 00:01:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1FDBE6B05B4; Sun, 29 Nov 2026 00:01:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0EC9D6B05B5; Sun, 29 Nov 2026 00:01:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CE7336B05B3
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 00:01:58 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 38C8C16032C
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:01:58 +0000 (UTC)
X-FDA: 85486959516.11.75012D0
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	by imf29.hostedemail.com (Postfix) with ESMTP id 541BA120009
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:01:56 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=rLF56wEI;
	spf=pass (imf29.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.48 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795928516;
	b=41GF2t+u7DXlz5Qq1VZDI3z5/iLzfH13ze8c+UJMQPn4CiAJW2ifyOM0BxZCJtt+iFJm30
	EWy5kSRbsLtGmP7JOarjXUKLXBzt8njD6pHl4r1TjeEIyI1XNKsvoJTZSYt0UAG0SF/0Or
	JyhX4KxtNereh+P9F/yl4k2tuLak0oI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795928516;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DJw89Rfnixrp9PF2ps5+PfuwZCEhwutee71X/Jvp99s=;
	b=l5a11fOrOQqAMCTkXzNKd6hLbR3oaUfh/4WFmwT00Xgpni7sGqcvIDHq9Lhn36A7NEkINb
	KAukOalCF1QMf6F11Svq8GuJu1f9GXKeX8hqzs2mJ0Jf1NCLuOOkEauPopu5BFw1Vgdkvj
	Klz0BMm9PSaKqhB7YOQVfweLwI0QoBs=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=rLF56wEI;
	spf=pass (imf29.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.48 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67990a45e02so9456210d50.3
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 21:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795928515; x=1796533315; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DJw89Rfnixrp9PF2ps5+PfuwZCEhwutee71X/Jvp99s=;
        b=rLF56wEIaP/d9IcnTuy04XgpzelcrQSdxEA3Y9d3NlfF8hs0sCHei2czRmlM1xm9ya
         Xndbdb5h1q+Q/SCCkIAHSWJAmsSOotJqefb14QZvkRelrgeTjWOYVQpRrZxwOk3E+7lP
         N4xD5nWLK2N5GjZXKr7dGFX7HEdeh/fMflHhc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795928515; x=1796533315;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DJw89Rfnixrp9PF2ps5+PfuwZCEhwutee71X/Jvp99s=;
        b=aCYAKcAQo9rKzLXg3Y+PMzJqVF7C+UVJ0swViO4zpK1SA+lgn/SdZwfJSFu/C70+34
         6+/u6YatJyykIhLPQGva+qJkj8SfD50gWrPaaWkjth/Q54e+BWtKetIoI1P95KfGNZR1
         1Sgh178xksPewUc2+ADFDakrWi4apAdEa/A5sDWzEmohdACTmzprUovlDirZhlze0IA7
         eerE283qhU+YCGbzXVly1MM+5Ya71FZVltwPcMz37oxDPn5AtEmP28E4Bvg8IzR95/BQ
         e5sw9vbxepP6lW8uIGjBDCnJ9P81bLRRvLmi0vV5WDuZ0T4PdZfVLNf8bdMfrlxcZN0e
         VMBA==
X-Forwarded-Encrypted: i=1; AL+hErE7er3DXOmf7VTxQPwNFpZmKZFwCSy3Y/CdzBhbvTvu9M5xLJ6TENQGzGF9mOV5+MKZHlboIJHixg==@kvack.org
X-Gm-Message-State: APuU4Z9jhaM5RXwSnSsi3o51jWoRkHZlpJt/fbYU6KdbezlzaHU6wiHl
	itQp+xLiFYq+KlKeMw+NJ9kUTzqczCzdYMLXNtxAihCrPK4KnRiMWf3pTXaaGjPV7Uc=
X-Gm-Gg: AZFdTZdNytDRMdqxrgo9P3Z9/ipogZb277nhkb5Guv2iNgZ26/gciGvxEtQDRTr7tq2
	84AZKkhQOwjxFAc6jJ+wSF+a2vVq8PHgZjpxzBGp5cvuPTEojEX7JRXBC8CS5O8BzOb+r46czjb
	u6U1iAx62cxAgnhFXB0JCySXmdR1x3jDmK96Qpjo69QBadqeLUcyTQMgmqpJiyElLgvfODBioVL
	ujKfzI+yftJa4CN9VMs+oIu01frYVo2QMDcr+8j/Pxq7OklhIFkcVkJenhRHZt9oW+8DJ3VAGe7
	5U3bx5yrIBxqYs4TNWQMfzhLDiOIoJ4ibybRo1lGXwjpE0J6sJ5Js/l+3B9oAng+GMVA15sAuIx
	2D1g7jxJ6bYw39GIujOZVyN7E7SF5wSqUL5SCKtfbFBIDKegaQDXBO8qinAZjTneRrThbPO6zrI
	93FY1GgaSYULo6i5KnHsI6YrX4oUsgFFoiqwxjdSHk7Gu203Hx+AVbVRjprT8XFRG4nYf1PlGfv
	G2aNExcxquZJkIpJZEF63gmI9Zopp4hyZBPWva86ClghV9zE7SduhUQvx26zu546PSCzL8no5IH
	hAr6GZEzpFDiG6fp1Q/fhszi4QkydKoGiRYHJ8s9ROEwT7EdjeNOn2Gyg0gn3YvMIBuCAjaMctt
	rb9IC18zyTnNqeXnWu59Lspw4vMjIig6oLT8U6jSzcIZDHUTBGs9SZlJoZzgcSDzpEHX/A2F7+C
	hbKlwIIHrCPM5mITiu51fsdJRD6vAJBpv+FxP/mwglGX7GIdMk6ynMtwfeaX5LDQn0qYif3C2b3
	Me943MS9W1RxrvjskYC/WY=
X-Received: by 2002:a53:c7c7:0:b0:67d:bcde:a159 with SMTP id 956f58d0204a3-67df44922b1mr10609143d50.90.1795928515510;
        Sat, 28 Nov 2026 21:01:55 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33e01e1sm13397445d50.23.2026.11.28.21.01.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:01:54 -0800 (PST)
Date: Sat, 28 Nov 2026 21:01:51 -0800
Message-ID: <87b6c744e6413d49872df0ccbc8798c409df51b6.1795928397.git.chris@chrisdown.name>
In-Reply-To: <cover.1795928397.git.chris@chrisdown.name>
References: <cover.1795928397.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 2/2] kho: count bootmem in CmaTotal
To: Mike Rapoport <rppt@kernel.org>,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    David Hildenbrand <david@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 541BA120009
X-Stat-Signature: 8bzroikzwzxme661maaeiyaspjuqoe6z
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1795928516-187891
X-HE-Meta: U2FsdGVkX19WSf+zjBIWN+QFPF4f7DOB3WyPepb92xNJS3bP6kDH7/sraiYXNEqDNDaniI8sMAsIiEFcoBM7dIscLf6MwACk4fq+MnFY8RfxKBZO4LGVyvpor93+DSf+oxoVRuly1bvNeFuF8YJxoNtsqPrG9/VsYv4VzJv150A6t2PWTbgL1O/GAxA3y8TaJhFsPy606pssLhu+/n65DMdHC7hQnyYzWAdCi0AFMk82FyOFzIwOKtxaChOsdHKw/isbzZKrGwYyGFYAGPv0+V6MEpcXbUB1c/VnzmJ+pkkTYus97oTEfRM7abt45fGfp1jjyBQQv8pdLpoPoTsiynHwPNCcNxPPyL19ozrGbgj3FF4TVVSi/jZST8lBz9jivv+PanIXSFYXCDBBWsjKkUw+NDV3ZHY+SaZiCMSiZwfUMybPl+m5dGoe0dvb/hLCHAQIJ0LUlXQEYIkIFEI3dwDOoQHy/Low0Nrz99zt3JAsD+mu3B4QT+uSaGehMlyXQXsoQAwSP86vFk/TJKRnDamNQvsP38m/zLTk2ruaGftBy/L49P0Sash+O9gjKjmWFFhmLdJ2hyjr1UWGSC6JPW7GH/9BKOgnGYLuNBARtQWSVn3KwJSLKh/wAidcr8iMaz7Oi1ojgvIjsj3sp8q06xmt3Wh8T1P1b49ewyuMEYTs7d8L3UUboWIeotXJ//+DFCSoj+pIgGJaPYrDS6oW67XTPIg+d6PhXc3h2PsZjLSdOjMCm05byLtrrb7D7TcEQVxQ7Jk29XNnJaIQKaye17xTSJG1qw/cnckKPRiFnYYPJ2i7ySyHIf+4n7dg62TgrqvJai18Mp5TchRf2tNRywHRbUUMjqRnpaOyQTaByxSKK9vnDW72p9cAjW/kNTkYzQjMJbkVRvw3kdTPOyosCiRPPRea+IuBKTmI+KpMabKHWyHeIseSyHc6pLK4tWmKjNe9Nur5qdhohy23ZZv
 1IZVrr5V
 Stu4MSSaPKvrwKRMoS3uU5ER402B3hJIvBcVNHQBmhq4Iuxc/Wgz0yzsO9x8YB7DfVAtVhigFHBHZ+cP10mzdu1YGIDgbgdpx+YzCJ1sgH2NmBNrRuR60217tvkiAXoav1iVe4sMo4gNr2kIKFKhPO7PzABLs+BMAdUvTQTK51guOoUklib50dKodz0TsVk24Jcst8Cf2Gz+myJFYzsDI7n9OxJWqnM0uzTAIcoHJVFAzDOjvdnu247uF7atOkD6hgW9MDutzwG6Ike9AmxXX98cdVr6B76ajYDO1HpVzkzhVkVk5DYnYdTwTvBIRWL5NStbRbuJc+4cyUE0D4hMaUa/wRKaQ5GkrtD+GMYDYBYMOT8ISZfYRpmnFwtCi71Va/NDuRdalMat2QgweQB8UI0oe5hUgUbUImYgZtzaYf6JJM7kti8a3Y4LIFI+EHN/8Xyd2QOHgOO/NKWsi2mW0CkeLQLp5ggK2Q3BeaEuAJUN0XADalEWSD7oHbHGkHaBsvBdPiGaoveYwNyzO9ZDa9qOq53yual8AZMvE0guQLB5/4ZBuw+sgpqZ6g2tXJrzGrkrfZnhLpPzMeRBjlbJRTaBNpqon3yyYP8P9sKzzhPxCdiSIyJNjPJWf7gGCjLmwSzg7yb7cPxndbKQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

/proc/meminfo shows totalcma_pages as CmaTotal, but cma_new_area(),
cma_drop_area() and cma_activate_area() only update it for their own
areas. As such, bootmem is never in CmaTotal. Bootmem pageblocks are
MIGRATE_CMA though, so their free pages are in CmaFree, and without any
other CMA areas CmaFree ends up larger than CmaTotal. For example, with
4 GiB over two nodes and kho_bootmem=32M,512M,256M, which is 1056 MiB of
bootmem:

                 cold boot   after KHO kexec
    CmaTotal          0 kB              0 kB
    CmaFree     1071076 kB         988188 kB

Let's add bootmem to totalcma_pages wherever kho_init() adds it to
zone->cma_pages, that is, after init_cma_reserved_pageblock() on a cold
boot, and in kho_account_incoming_bootmem() on a KHO boot. With this
applied, CmaTotal has bootmem accounted correctly after both boots.
This happens long after mem_init_print_info(), so the "Memory:" boot
line doesn't change.

Fixes: 3dc92c311498 ("kexec: add Kexec HandOver (KHO) generation helpers")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kexec_handover.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec_handover.c
index 7cc87338df24..8efef4a37991 100644
--- a/kernel/liveupdate/kexec_handover.c
+++ b/kernel/liveupdate/kexec_handover.c
@@ -1886,6 +1886,7 @@ static void __init kho_account_incoming_bootmem(void)
 				continue;
 
 			page_zone(page)->cma_pages += pageblock_nr_pages;
+			totalcma_pages += pageblock_nr_pages;
 		}
 	}
 }
@@ -1950,6 +1951,7 @@ static __init int kho_init(void)
 		for (pfn = base_pfn; pfn < base_pfn + count;
 		     pfn += pageblock_nr_pages)
 			init_cma_reserved_pageblock(pfn_to_page(pfn));
+		totalcma_pages += count;
 	}
 
 	WARN_ON_ONCE(kho_debugfs_blob_add(&kho_out.dbg, "fdt",
-- 
2.56.1


