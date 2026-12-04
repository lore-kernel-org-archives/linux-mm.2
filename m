Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1EE61606A334
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 09:32:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yxEPzJpX
Received: by kanga.kvack.org (Postfix)
	id EBE3A6B00EF; Fri,  4 Dec 2026 04:32:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E96626B05B4; Fri,  4 Dec 2026 04:32:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DACA76B05B6; Fri,  4 Dec 2026 04:32:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BA93E6B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:32:21 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5C3101C20AC
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:32:21 +0000 (UTC)
X-FDA: 85505784882.12.DDCF914
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	by imf28.hostedemail.com (Postfix) with ESMTP id 6FF5EC0005
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:32:19 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=yxEPzJpX;
	spf=pass (imf28.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.48 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796376739;
	b=3s1o0f0RoKc2BFvoMIcomnyVuBynoZCo9If1R/uYQHzEXVTg6SSYNvxr7wRTRvDGPxEHzc
	4L8L1a03dfqyO2uJoloyhfcLyT3lsq1G/s/SX4jcdlzaQPUHwk3F+jrswvdQ24XG8jxgMt
	1juFhWpw2UdTAbMFxzg4otpIdjYHH6I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796376739;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eZGkpcXdxaupEFzL8Evu2QWcrYDgz1Aw3JSoecvRRbU=;
	b=mxX/WQNf3fr7jz30RSxw4qmfjQ4AFpR1QeCefkCYnnGACDBfsjs5LXTpVDGx/18TDq/qhJ
	uz8av+V2U0cK94nbxk3WZVaEDmVim3AzuzNQPX2LyXuSo32ln9p38S/WQjvINggSNZCMeI
	YckOZAv4eGsnIOm1Kcs2d0coywg5nq4=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=yxEPzJpX;
	spf=pass (imf28.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.48 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4aa5833c263so541995f8f.2
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 01:32:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796376738; x=1796981538; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eZGkpcXdxaupEFzL8Evu2QWcrYDgz1Aw3JSoecvRRbU=;
        b=yxEPzJpXaJIOaar16Dr4jEyD9d/+F6AUVcRAkRWKv5eiyMGUrWbhCsrtPi2EJYHDWG
         v4Cuq89jzJD1CtrMcNXSop4OZ5LUNx8CKAmV3HaO6uswxwoGAVLFbro/d+65s4GTuJ1F
         UjqobqsDApbE+0JGiFgHiSI2dX6/fyzLZMXy9VK0Rkq1Bi8dHFiJ5Y0OqJyZIj1jYdRM
         Z1UBMqdlX6bioZp0PbK0BbONf454S1Vq+PIFrqwTzi8gk5v4qXNx9nsOQRfYxqCrbH9Z
         0V1kVWH+o0SatbMt9uve2VSSHuRymnT0WCGlFTFFNNmCfL68lXWtu7Nnxnco2mQsvSqH
         Bejw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376738; x=1796981538;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eZGkpcXdxaupEFzL8Evu2QWcrYDgz1Aw3JSoecvRRbU=;
        b=erSP5/45EnmZwLzgXv76WcE1N8jY6j5FtDwDHFlJwb4KZNcElfzcCB9r+tjRQOAjy0
         ty+afZ9cGeUDNV8c3LsFTM1Clt7nTo4rItVG7Sd3BZNhLnjeNNyG+xmRpsJLYoxLaUn3
         KxzNIiiZCPiUboGv44uJBhyurqgbc0L9JHl4QdDt0WouzHSBl7n2QIpd9Rh6JK8Tb68s
         8zc72ucSKPG5/Z+nuDHEikTCchsIfXu67THUKD6IIVHsx3Qh3oR9NwZnDzk7CDi+ex/O
         HGLxi/V8Q9PfcRRL/Asd2ehuIxNk4dJwMhD/y9R3+emvPVLrlOzWEu0ypXTJhlgQUBOa
         NMLQ==
X-Forwarded-Encrypted: i=1; AL+hErEAsmxhbW/dCs6u3AibxWo6NPuV8HDIRo3xYEfjA+Ny70l90bbtM66GkHBGVIFpbB/bZdlnSosYkg==@kvack.org
X-Gm-Message-State: APuU4Z+zQRGb8Z/BWOWSyiO4PRhVAWy2Ir1haL+OkQTLcWDdPArG3pgm
	KQtP3E3MvEsyIEoJkucKvHQYc7wbMay5BcsVOwCxXkThXyWsig+05Nun
X-Gm-Gg: AZFdTZdn38vxVPsrfPksuAFTaZrl5xzfw9cx/yFUCXsTEQ5jPiJAM1Z9s5fZTrb2R48
	SlBtP8NiV1yv8wjEzemoWLtw0WcencFKzfCvKp7FnWbWghLgqdcP3oxG1tVz00lEq749ELuOHMz
	4nL/ufz3qGGZnrt/SglnqcwXCP0h/E4YN8XW12Eqt38V4RQAlZchCnLGEORsX5VU0TcnjqOubsk
	AifsvjRk2EIH0bMm6pLnEN2r1lWh2PkSyv22JjyB2KOhrrc6KMtC38q55Co2HkLxHWoBZrbXdIK
	gEH+F+zMps5c11jyQe6VN1gKWejLgKW/Kk/rSK1bHj3iof0dpy+Jpu9Wf26GwNvUrPKnFgc5WXw
	yeujzKNHf89MYXlEoV8sJXi1UtNZigrUvRvY9bXIevxwWXScdsaPdAsESLcFAdMyE9wElENh4TF
	EXWrty6oiznKj5OPGg5wzb6K6gyHQYuFORW+6li7KAEGTsozn28ORDCIJc45wr4PGZ98AXwX/d2
	UJbRRwYSJGtOLra0+mRon9ogcV5jBOkmzvpIIpsaopzhzaduEak57KYrweS8fHsqtgEkO6kQcqh
	tlm+Eve1NflNQHOxyxO+cBbWdnnJnI3LRah+26UsD+SJGt7rCG2nk5FPeKPMGddFn0p898Ml7K8
	H
X-Received: by 2002:adf:e183:0:b0:4a7:9630:7b5a with SMTP id ffacd0b85a97d-4d1ec6343admr2626765f8f.47.1796376738036;
        Fri, 04 Dec 2026 01:32:18 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace05sm4656214f8f.12.2026.12.04.01.32.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 01:32:17 -0800 (PST)
Message-ID: <7ef2d75c-defc-4714-97a9-83838b4c4f09@gmail.com>
Date: Fri, 4 Dec 2026 10:32:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/4] userfaultfd: mark THPs moved by UFFDIO_MOVE
 soft-dirty
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>
Cc: Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-mm@kvack.org
References: <20261203-fixes-uffd-sashiko-v2-0-308ce557a7b6@kernel.org>
 <20261203-fixes-uffd-sashiko-v2-3-308ce557a7b6@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-fixes-uffd-sashiko-v2-3-308ce557a7b6@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 6FF5EC0005
X-Stat-Signature: nmipsdj35f3xi3smx4taqd6chfs3eqwk
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796376739-408297
X-HE-Meta: U2FsdGVkX182LCiHK89EYD0HgzYpoSQst03pv54WuIfA3kFMw4A381MbzvXhBI+WVn9gTy02PQpAZWfU24dU2w6HEkF8Zswl4PBAY8xpLZML5pO/PNY4JI/ahQKbNY1o/VH8cML+MBadRRL5eiLbtZNQrlX47Khhytde+fr7nsgFPdScFgtzg+s+U33F6Z520vVUSeEKDQlk4EIDE0DWC2N6Knm35Z9yiZAXJjXvQTHc9ymoxVZhJr1IBxUXMEwXeINodwQNvpZdeC1pRpUVTpuDkalNMPV5l5kasIPYZDwPju4Z9580JLZOqJjYVY5uQcqrJbc0EmAaRuP3eUexB1HhwxlyVT2w8oXBM0sX3yEE4znA6G9Ks7IWs2PbndCTbunrTR41DOWzrEICW+uOMMTGIfTDAw3fTz2M8SFRrTJr+Cfar62AbgKKwZurcoLTP68J2s0jQI8S5adjoN7X7dhtIba6EJqpU/7UpLAE/tXmrPw187Gk6lMcztZ7GG9WxMVXv5OaCQzUGhGGj1oGLiiHinN0d0FnLMvWw4dOZDB+knCf+yIGCAjiwFJnQGW+DnKqVu0HSa2gd7xx8AyLBQU68uYYFlqmqF7AVs7KVRbic/zv1NO0h8GOTccxYxq+yvQszIPZeq56f/zTVtwZ1TvUcHNJk6n6PfVga+zRm6RTejdXIbUuhQGOpkzbWrE2MqU6mtvXa/SD5bxMiezq2+H7+JfJvU8wHmysjRs/hctnnbqi+rFlZsPRcuyjMakwD9frDv9+Ys7Fw1MhhJerxz+nfu0fmnLeGwAcfUf6vRDBbTd8nUueDLu1P9XAwy0VpDzkKD9K7vbnXPaJk5bvc8s8fe9VU0zwKZZ7I2keAccJ4m2ONITmqk9phdzLN7QzAY+m8ADM8GImZPlaRxlgZVJzt86eV7E95EgxWTonvqru/buOdM5D/zjcUCpayVjaK1FHsxNNN2380BnZjY4
 Y5CCjJIZ
 oZKmhxtiO0XjD3VWNXySjXp0v7OvSpnt1EKk6UmroXrZvwPImk+7rdeDtUwnBaeexw8IjTrfde3+RIOWdjGNaoTFiq4CS0/wDsjjX6zCtDYiotxB8ti1280KF7hZdGLS/0MGmLSigM1lKW8ZryA/nIjr8EFor6q6KQ3WfT1B47KdRxScNifvFbQybCAqiE6OtUndqTPV50qBnromVHtmbABbU+yzf7l85du7VSLMwPxampZ4I0HxUg4OtuQTeNEqgdpOHt93x/9OJ+e9eS7AWaZg44d+DTxKD+d6wTKvmXMMIW6KHF1S9QsRx4xeqRclbU2kWKRMdlL1lxGVzhE5xJ9ZfRUqc9mrVesFjOYEUxpIBRXJGJmfeej1UTiRnQhyFnM99Rn1mr9ebza6kHbzLWtN7jqS4ygI7if+3B54e12RvUSx1rqCsmR5dkKV2EHRabRnuVVMhFAcL6DtkpbMd4Aumt/8VC16IayLFjir5bj3Bea2wpARq9g31y9DK3YMkDfkefe4XXMuiEgGazA5p1dmU5UtbCLncmTOtYh49gdPYpKzq/3Mp+QKDXiL/oVaK+KuqO+CRA4ySPsKE9h65LuJXhfQyIRXN7CPNy+4PzMNdr9Z4IZV/zqKNuuCNIl4IjWj9Uii5M36VkhZjApI5skt9zpJOtnbuj2tp6bUshse6zZtg2/ObYOOl3koMizMBC/n4nQxQoGWJ8u4yDBr0vwr/aX+JCkKMmzVKpIEXXz3K3vosnVs13FN6Nw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 6:15 PM, Mike Rapoport (Microsoft) wrote:
> UFFDIO_MOVE marks moved PTEs and a moved huge zero page soft-dirty, like
> mremap() does.
> 
> A THP is the exception. move_pages_huge_pmd() creates the destination PMD
> from scratch and does not mark it soft-dirty, so soft-dirty trackers such
> as CRIU miss the move.
> 
> Mark the moved THP PMD soft-dirty with move_soft_dirty_pmd(), like
> mremap() does for PMDs.
> 
> Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

