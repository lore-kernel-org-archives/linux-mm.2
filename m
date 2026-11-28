Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2DF6C606A6A3
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 18:27:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=wyegrGuq
Received: by kanga.kvack.org (Postfix)
	id 855A26B05B4; Sat, 28 Nov 2026 13:27:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 805C26B05B5; Sat, 28 Nov 2026 13:27:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6CE5C6B05B6; Sat, 28 Nov 2026 13:27:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 410486B05B4
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 13:27:38 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id B5941A0764
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:27:36 +0000 (UTC)
X-FDA: 85485360912.17.C8DF4CC
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	by imf29.hostedemail.com (Postfix) with ESMTP id D2B8F120003
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:27:34 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=wyegrGuq;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf29.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.41 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795890454;
	b=KB4YsTFJFDTMJbrCJ5rCLzzweGBFBJRatP3ITg1bccG40y0TGncxpgufy3AQQk9T0iXpwc
	v5yuLRZw4YtApKsYWXPe/6HsMyfgL8UVyDSTudeANbIoCdUNx5Tv9H2Dv0k+92kWISAf6Q
	RPoRQ8DcYjwusMTtcXpfnWxOAAVpFww=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795890454;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pH+IIUxEHtaoxheYVASImFgJqG0OeXX/M3zAE0ZQvac=;
	b=PQmDZOwuMT6K3i4flIiKG2TUxQvFEtgImTnF6o2ae+GfLtZ29Kn11k1xz6C9NhkPHxsfS8
	sbXaoq6oFQ/wKNqiafnwEArTtjlshi8R2fJ1WjED/gu0rPlsB8TstqsAiVXGuDRTJ+p+Pw
	R2fCCcTMbsTUgjjdYnB8yWVo1cVKZJo=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=wyegrGuq;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf29.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.41 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67da564d9f2so11669138d50.1
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 10:27:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795890454; x=1796495254; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pH+IIUxEHtaoxheYVASImFgJqG0OeXX/M3zAE0ZQvac=;
        b=wyegrGuqj+7Jb6yZSEm+RH1g+iOpFF1w7frDgsGfFxun+7oP6YgplzUnvJaz9rcJPe
         FJKD6utQu81zazfB/cPVl8rH0RFwoeXTcqaPsRggFXxQRX+KkbLcE4aqGW18gJuMDijc
         kFLBSM6Q5l4pvatm1eGQ9HFZr530UrlyHQXnA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890454; x=1796495254;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pH+IIUxEHtaoxheYVASImFgJqG0OeXX/M3zAE0ZQvac=;
        b=l6x5KIsPSqca+t7D3b2TJ+8gXbPZWQUPZmn2piQNBz1Yqgau7H8Gnzk8fGYdwdRCF9
         62qW7cWL/300CDUMkp64YDdGlZ7rhWYqPxv/Yi1bDgEjBu8apbES2YhR4yY1m8HppE6d
         AaWvwLWA/det19R6IxWMp2ulhjy3Ks5DsoeNL36P7VRJ0DWOGnkVNClPR9UUpR07ZmH0
         dCuR8m7dISm0BUQFHXIkf+JzS6UUuRBy18Ajxcp03kFT/MDrRPh/BnanPNBDK2paqIQS
         9r6RhD+UPJoNDzLP87QweWNLyMnyAkx1eyyI6rZwggLikR9sO0kdkGYVIkYEGn0iVibq
         kR2w==
X-Forwarded-Encrypted: i=1; AL+hErE04tQLSFoxbORaEOkUZmu4yUKOpjVLO0tQ6aBT97ApHo3NNfFNawqMK9FilX6oSReVl1e9lLVa3Q==@kvack.org
X-Gm-Message-State: APuU4Z8EGDVupkY8ITup0jgY3rjaW7qhy57b9OWtU78K5eRjDpLAA9yo
	S/uh/rWFyDVucDznGV2JICxHRNyjsFJ/MLJff+89BdEfBQVvjNP+RHVXhNwDX2AZKq2sfXCOW1Z
	H89ZPpD+bb2WQPkirtQ==
X-Gm-Gg: AZFdTZeeODbka3KSvTv8mUiPYZLXk84qdOajK817EILQ9lZXw0EoGYfCxoINlw5uF6+
	KA4iL0ohHHARb7w2XfidndTIRj/cpma3PttoT/DdDL6pBkaKFZ0whKW/3vUzEtFFGtNdava5/Cf
	Igy8o4CKX+C2RvuSatbncoMoop5dIfdTQOgWJ60djivFWrKr+lXGNM8B1D5ISbCxupCXZZfVnoK
	MMsx8EbBxYfuiLP2dl9RCd2CwG5rxYPcOTpEPRHeEz0z/3sZnl2pXTq+nDQUj1XXDJCytBalM+6
	z7v82+gLcacjWI1WNPMc0ATJpYhmeNM23X3l97ZQsYxBOSpgRQ210x9A2V67G2KngSmsoiUSqpR
	xfKjejwTJWT+x7hMZqMh1PKeMiGRUjXjt6bySE6xnWl0AmClcyw7ADaczPacurM3mnHgStFNp/k
	vEobKy2qSZZhGYIcDrXXf2K0rn2vmtT3G7N9Akhme/7vmODQ5bDpX7+JnyTVTHH5JmVXLeBwkOU
	IA0kdAkDHBGfY8HMRDwBdBMAVICry+V+w+oMKYfQZspEgmsRBLWZdkau7cfova81PfEs+Df9j0X
	VVwYK5/VNyyEvuwP5MHGprm5IZeJsSNd6c5JYxPrqJd31fW+CSBbXWHWLnpfaBcccp8VK3ILpiZ
	xS4+RWTQ24/iimD+YpAOkk8xXJpoWAQA/ilzGaGHPs+IEPlVOpx5GYuNCjz6Z6rbsy0Wfe/GOEl
	Ds893AFT63ob1Qzo7OQcELPlWJjjP9PCwS28gcVqXi4cikwkBfaBYbCzL9Cqae/NJ57wRajDkiG
	YieCvdNiQDZUNFtH3mKI0Q=
X-Received: by 2002:a05:690e:d4a:b0:677:bf19:f062 with SMTP id 956f58d0204a3-67df4455068mr11255646d50.71.1795890453916;
        Sat, 28 Nov 2026 10:27:33 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df30e4407sm13153091d50.0.2026.11.28.10.27.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:27:33 -0800 (PST)
Date: Sat, 28 Nov 2026 10:27:32 -0800
Message-ID: <4015fa169046f1ac59bf3d8b0218a2c2e6c7ed22.1795857773.git.chris@chrisdown.name>
In-Reply-To: <cover.1795857773.git.chris@chrisdown.name>
References: <cover.1795857773.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 1/7] kho: Reclaim the metadata page left reserved after
 kexec
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
    Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>,
    Baoquan He <baoquan.he@linux.dev>,
    Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    kernel-team@meta.com,
    Breno Leitao <leitao@debian.org>,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: o7k7wd835zj6xpgh8bfmyx534tq976fx
X-Rspamd-Queue-Id: D2B8F120003
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1795890454-463484
X-HE-Meta: U2FsdGVkX1+5y1pN3b2FQcEj08Yv9rMv+tH2uWEV6nIJ9PGr1C4+xqojf9zpPJteVpQ4cM9bl0CAIDbyIE0jcE9xW/2gXWv5dNdYQKA7POCBaYhtiAkgrH65GS3lcIT/Vb6cn+zfldAmiipRJFkw0PzBcwSANUW131VbNrAJodCYs+4nPHuc4fL67urItcFA+loHaWvIZPKeBouFroCdHCsFkdi8gKttpTtbSrJHeJ2CpZ3ODSsEnYszKcLNtbeCJ1k5o84/Cz5nJTX5cG1LlzM7UrmcmlBUi2zKtim9nxELXMeSI673/bgcRhO7WaLoPXvT3g82iA9gJqYEKiCIUJTHbjquQ+JECdyhQ4KkVN6OigDRTGosdQ+q1qVW/TY44CPGiGYPdqeXi+ZG0Ja57Ni/oXcjFMp/I/Oh5sjlcf3YvvZ6CW6+camHFP6dd+AIkM8YeLII/DKhflfwhqzqZk59z9VYEN2DhZJPm2vvaN0fSX6RgVpfPUE64BoUYj92ktTerH7G4rRcW8/FhBkCSpUYV3kKO+UfILyfnehdgGtKjTp3shrIFw6x9gLexVK5Wq4yZ0U2uL2I1yDe8xltexITwsPxtwNcmC6GxZgACqlk4C4hJgs5/m7e1O4inPXUz6baOm53zfOd5Ay8CvM016hWUprk7ypLHFxEhBQLZt4+bOF/VWiS7qjNfqhK581C+nDq9J6JqSB5LnAtE7tjFe8Jlih+NQCbxmuSaXX9JLola2BGO4a7NgcHjk4KY+mzehl4VyCdrf9yQgK23IfXX9sYuyf5ZahX+TKTLshjLNtvXJfiVIq1auhUYywBbbI5hGxjvaQu0z1wdo1M7a040kS1xiJeM8OKTvDQscGtCA5oJ0gwAekOraao7kT3HeE7mA3iRWrirrevYiCCAdaApMyqwtl+t2xRTtpn+q/xDwTsH57KrPQbe8JctpAhOuAXmR9AWR2MtTzEdKPcy/w
 vZJLXR17
 nralBEG2d6XN8O+26slg9cz46udLbfJUT/7aZK9upqEjDgxGuj0C+B5Xwj0MiEUjgmbrKvnHieJAToQMQupDTokkv+L6tvm4NbCjlRrkafKQBV5VMY+aWx8OXq+//2KplYt04wgBip3iYDGaKxLDjXnVdZAZZSRYKDLrFJeh+26T9p0eQpHqqwLtBlTGEL2qShdO9nioL2G5Te1GBc/jkkcuFQ4h4CkHlwGuf1aINjw75Po2vyKQII6hdCX06sDAEahtf9QcxLk47TLG58QaV6L8hKE1zX4SnUYES2NY1q4uDcO/puYMt0FVSYxIDIialItllFST1phqgm2RXHSqN4ceqWwjwqtN7FRrK9hItijprWZqPmP3S4KYJWdYrJjeuodMz2qzGReGpFRnIfqLL67D2l2DFxXJZXBYtg1dLQkY3RroY+SITziW+6w+aPEhU2n660M15EaOKDsMScEq7JwdBD93SufPc6J+xKAzkNwbaC7ciFzZVgI8w7vVW7VqR2/jhxrIIRZm7W0p8eqCqR5ESWyuy4P6h2+pdB4IsSXOlBFkyf0/072mOEsc8C2H05W9AEDfzcuXZZCBF0Qr9vJZjPxKzFxQAL2/J4YwcfkX3v+hPoyXNSbtG8n3hpXzAdC0WMk+d/PqolfeENE7O7NRGyL3MxTL2+BU1Oos5CnoHTrGfRuaTBDNuiFelbxfixQn1fk7LRGyEpgxqYKRzIazYUGZ6Mb3oO8cN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

After a KHO kexec, the new kernel keeps the page holding the previous
kernel's kexec metadata reserved for as long as it runs. It only needs
the page once, since kho_in_kexec_metadata() copies the previous release
and the kexec count out of it at boot, and nothing reads it again.

Free it with kho_restore_free() once copying is complete.

Tested-by: Breno Leitao <leitao@debian.org>
Reviewed-by: Pasha Tatashin <pasha.tatashin@soleen.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kexec_handover.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec_handover.c
index 38e65d210cb9..233c126f6352 100644
--- a/kernel/liveupdate/kexec_handover.c
+++ b/kernel/liveupdate/kexec_handover.c
@@ -1814,6 +1814,8 @@ static void __init kho_in_kexec_metadata(void)
 
 	pr_info("exec from: %s (count %u)\n",
 		kho_in.previous_release, kho_in.kexec_count);
+
+	kho_restore_free(metadata);
 }
 
 /*
-- 
2.56.1


